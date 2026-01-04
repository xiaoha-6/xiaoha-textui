import { useState, useEffect } from 'react'
import TextUI from './components/TextUI'
import InteractUI from './components/InteractUI'
import { UIData, UIType } from './types'

function App() {
  const [uiData, setUiData] = useState<UIData | null>(null)

  useEffect(() => {
    const handleMessage = (event: MessageEvent) => {
      const data = event.data

      if (data.type === 'show') {
        setUiData({
          uiType: data.uiType as UIType,
          text: data.text || '',
          subText: data.subText || '',
          key: data.key || 'E',
          color: data.color || '#ff3d3d',
          showIndicator: data.showIndicator ?? true,
          indicatorActive: data.indicatorActive ?? false
        })
      } else if (data.type === 'hide') {
        setUiData(null)
      } else if (data.type === 'update') {
        setUiData(prev => prev ? { ...prev, ...data } : null)
      }
    }

    window.addEventListener('message', handleMessage)
    return () => window.removeEventListener('message', handleMessage)
  }, [])

  if (!uiData) return null

  return (
    <div className="app-container">
      {uiData.uiType === 'text' && (
        <TextUI
          text={uiData.text}
          subText={uiData.subText}
          color={uiData.color}
          showIndicator={uiData.showIndicator}
          indicatorActive={uiData.indicatorActive}
        />
      )}
      {uiData.uiType === 'interact' && (
        <InteractUI
          keyLabel={uiData.key}
          text={uiData.text}
          color={uiData.color}
        />
      )}
    </div>
  )
}

export default App


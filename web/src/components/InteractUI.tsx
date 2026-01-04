import { InteractUIProps } from '../types'
import './InteractUI.css'

function InteractUI({ 
  keyLabel = 'E', 
  text, 
  color = '#ff3d3d' 
}: InteractUIProps) {
  return (
    <div className="interact-ui">
      <div 
        className="interact-key"
        style={{ 
          borderColor: color,
          boxShadow: `0 0 15px ${color}40, inset 0 0 20px ${color}20`
        }}
      >
        <span className="key-label" style={{ color }}>{keyLabel}</span>
      </div>
      {text && (
        <div className="interact-text">
          <span style={{ color }}>{text}</span>
        </div>
      )}
    </div>
  )
}

export default InteractUI


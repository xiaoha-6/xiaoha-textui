import { TextUIProps } from '../types'
import './TextUI.css'

function TextUI({ 
  text, 
  subText, 
  color = '#ff3d3d', 
  showIndicator = true, 
  indicatorActive = false 
}: TextUIProps) {
  return (
    <div className="text-ui">
      <div className="text-ui-content">
        <div className="text-ui-main">
          <span className="text-ui-text" style={{ color }}>{text}</span>
        </div>
        {subText && (
          <div className="text-ui-sub">
            <span className="text-ui-subtext">{subText}</span>
          </div>
        )}
      </div>
      {showIndicator && (
        <div className="text-ui-indicator">
          <div 
            className={`indicator-light ${indicatorActive ? 'active' : ''}`}
            style={{ 
              backgroundColor: indicatorActive ? color : '#1a1a1a',
              boxShadow: indicatorActive ? `0 0 20px ${color}, 0 0 40px ${color}` : 'none'
            }}
          />
        </div>
      )}
    </div>
  )
}

export default TextUI


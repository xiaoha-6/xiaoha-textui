export type UIType = 'text' | 'interact'

export interface UIData {
  uiType: UIType
  text: string
  subText?: string
  key?: string
  color?: string
  showIndicator?: boolean
  indicatorActive?: boolean
}

export interface TextUIProps {
  text: string
  subText?: string
  color?: string
  showIndicator?: boolean
  indicatorActive?: boolean
}

export interface InteractUIProps {
  keyLabel?: string
  text?: string
  color?: string
}


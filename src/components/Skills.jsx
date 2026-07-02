import React from 'react'
import './Skills.css'

function Skills() {
  const skills = [
    {
      id: 1,
      title: 'Adobe Photoshop',
      description: '精通图像处理与合成，能够完成高质量的海报、banner、修图等设计工作。'
    },
    {
      id: 2,
      title: 'Adobe Illustrator',
      description: '擅长矢量图形设计，包括Logo设计、插画创作、品牌视觉元素设计等。'
    },
    {
      id: 3,
      title: 'Adobe Premiere Pro',
      description: '掌握视频剪辑与后期制作，能够独立完成宣传片、短视频等视频内容创作。'
    },
    {
      id: 4,
      title: '剪映',
      description: '熟练使用剪映进行视频剪辑与后期制作，能够快速产出适合社交媒体传播的短视频内容。'
    },
    {
      id: 5,
      title: 'AI 设计工具',
      description: '对 Midjourney、Stable Diffusion 等 AI 设计工具有涉猎，探索 AI 辅助设计的新可能。'
    },
    {
      id: 6,
      title: '快速学习能力',
      description: '学习能力强，能够快速掌握新软件和新技能，保持对设计趋势的敏感度。'
    }
  ]

  return (
    <section className="skills" id="skills">
      <div className="container">
        <h2>MY<br/>SKILLS</h2>
        
        <div className="skills-grid">
          {skills.map(skill => (
            <div className="skill-card" key={skill.id}>
              <h3>{skill.title}</h3>
              <p>{skill.description}</p>
            </div>
          ))}
        </div>
      </div>
    </section>
  )
}

export default Skills

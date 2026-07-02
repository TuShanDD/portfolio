import React from 'react'
import './Projects.css'

function Projects() {
  const projects = [
    {
      id: 1,
      title: '隆兴寺文创产品系列设计',
      category: '毕业设计 · 优秀毕业设计奖',
      image: '/project1.jpg'
    },
    {
      id: 2,
      title: 'AI 辅助视觉设计',
      category: 'AI Design',
      image: '/project2.jpg'
    },
    {
      id: 3,
      title: '品牌视觉识别系统',
      category: 'Brand Design',
      image: '/project3.jpg'
    },
    {
      id: 4,
      title: '海报视觉设计',
      category: '海报设计',
      image: '/project4.jpg'
    }
  ]

  return (
    <section className="projects" id="projects">
      <div className="container">
        <h2>SELECTED<br/>PROJECTS</h2>
        
        <div className="projects-grid">
          {projects.map(project => (
            <div className="project-card" key={project.id}>
              <div className="project-image">
                <img src={project.image} alt={project.title} />
              </div>
              <div className="project-info">
                <h3>{project.title}</h3>
                <p>{project.category}</p>
              </div>
            </div>
          ))}
        </div>
      </div>
    </section>
  )
}

export default Projects

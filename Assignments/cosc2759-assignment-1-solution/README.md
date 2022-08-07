# COSC2759 Assignment 1
## Notes App - CI Pipeline
- Full Name: **FILL IN**
- Student ID: **FILL IN**


```mermaid
flowchart TD
		classDef A fill:#b4d3b2, stroke:#73ad73
		subgraph job
			X(Step)
		end 
		
		subgraph ci-lint [job: ci-lint]
    	A(Lint)
    end
    
    subgraph ci-unit-test [job: ci-unit-test]
    	UT(Unit Tests)
    	UT --> | always | CA[[UT Artifact]]:::A
    	UT --> | always | C(Validate Coverage)
    end
    ci-lint --> |succcess| ci-unit-test
    
    subgraph ci-sast [job: ci-sast]
    	ST(NodeJS Scan) --> SA[[SAST Artifact]]:::A
    end
    ci-unit-test --> |succcess| ci-sast

    subgraph ci-integration-test [job: ci-integration-test]
    	IM[(MongoDB)] 
    	IT(Integration Test) --> | always | IA[[IT Artifact]]:::A
    end
    ci-unit-test --> |succcess| ci-integration-test
    
    subgraph ci-e2e-test [job: ci-e2e-test]
    	EM[(MongoDB)]
    	ET(E2E Test) --> EA[[E2E Artifact]]:::A
    end
    ci-integration-test --> |succcess| ci-e2e-test
    
    subgraph ci-package [job: ci-package]
    	PQ{{ if on main branch }} --> |yes| P(Pack) --> PA[[Package Artifact]]:::A
    end
  	ci-e2e-test --> |succcess| ci-package
  	ci-sast --> |succcess optional| ci-package
  	
```


### Guidance (remove this section before final submission)

1. Refer for assignment specification `Marking Guide` for details of what should appear in this README.

1. If you do not see an `Actions` tab in your GitHub, email ashley.mallia@rmit.edu.au with URL to your repository, so that it can be enabled.

1. Implement your CI pipeline in the directory `.github/workflows`.

1. Refer to [src/README.md](/src/README.md) for important details on building and testing the application.

1. Commit images to the `img` directory and add them like 
    ```html
    <img src="/img/md.png" style="height: 70px;"/>
    ```
    <img src="/img/md.png" style="height: 70px;"/>


## 1. Heading
### 1.1 Subheading 
### 1.2 Subheading 

## 2. Heading
### 2.1 Subheading 
### 2.2 Subheading 
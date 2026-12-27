---
property: developable
when: [few-tests]
value: true
status: lean
lean: TopologyByExample.FiniteTests.Data.developable
lean_proof: 'TopologyByExample.FiniteTests.Data.developable D h_few_tests'
---
Exhaust $I$ by increasing finite sets $E_n$. Use
$V(y,E_n,n)$ at each tip and singletons at the records. The
star at $y$ is $V(y,E_n,n)$ and these form a local base. The
star at a record is a singleton once $n$ exceeds its height. $\blacksquare$

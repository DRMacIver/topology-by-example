---
property: countable-tightness
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.PowerRows.not_tight
lean_proof: "TopologyByExample.PowerRows.not_tight m A"
---
Choose distinct rows $u$ and $v$. The constant tuple $u$ is in the
closure of the tuples equal to $u$ on a finite set and to $v$ elsewhere,
since a basic neighbourhood restricts only finitely many factors.

For any countable selection of these tuples some coordinate lies
outside all the chosen finite sets. Requiring the value there to
differ from $v$ gives a neighbourhood missing every selected tuple. $\blacksquare$

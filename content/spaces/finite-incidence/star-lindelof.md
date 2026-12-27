---
value: false
status: lean
lean: TopologyByExample.FiniteIncidence.not_starLindelof
---
Use the cover by least open neighbourhoods. A countable selection
has countable union, since each neighbourhood is
[finite](locally-finite.md). Pick a vertex $v_x$ outside this union.
Its singleton face point $p_{\{x\}}$ must also lie outside the union,
since an open set containing this point contains $v_x$. The only
cover member containing $p_{\{x\}}$ is $\{p_{\{x\}},v_x\}$, so the star
of the selected union misses $p_{\{x\}}$. $\blacksquare$

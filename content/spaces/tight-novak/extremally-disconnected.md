---
value: true
status: lean
lean: TopologyByExample.MainClosures.tightNovak_extremallyDisconnected
---
## Proof

Let $U$ be open and let $E = \{n \in \mathbb{N} : \operatorname{pure}(n) \in U\}$. Since the principal ultrafilters are dense, $U \cap \operatorname{pure}(\mathbb{N})$ is dense in $U$, so $\overline{U} = \overline{\operatorname{pure}(E)}$. Because $\operatorname{pure}(E)$ is countable, its closure in the tight Novak topology equals its closure in the Novak space, which is the trace of the basic clopen set $\{u \in \beta\mathbb{N} : E \in u\}$. Hence $\overline{U}$ is open in the Novak space and therefore open in the finer tight Novak topology. $\blacksquare$

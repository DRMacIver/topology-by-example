---
value: false
status: lean
lean: TopologyByExample.Spaces.RationalIntervalsUpperSetSpace.not_countablyMetacompactSpace
---
The increasing countable open cover $\{U_n : n \in \mathbb{N}\}$, where $U_n = \{(a, b) : a < -n \text{ or } b > n\}$ — more simply, $U_n = \{(a, b) : a > -n \text{ and } b < n\}^c$ is not an upper set; instead take $U_n = \{(a, b) : (-n, n) \not\supseteq (a, b)\}$ — has no point-finite open refinement: every nonempty open set is an upper set, so any open set containing $(-m, m)$ contains all sufficiently large intervals, forcing any refinement of a countable open cover with no finite subcover to have infinitely many members containing a common interval. $\blacksquare$

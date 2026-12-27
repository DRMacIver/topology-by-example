---
name: Both factors of Todorčević’s pair are weakly separated
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.Side.weaklySeparated
concerns:
  spaces: [todorcevic-left, todorcevic-right]
  properties: [countable-network]
---
## Statement

Both the [left](../spaces/todorcevic-left/index.md) and the [right](../spaces/todorcevic-right/index.md) factor of Todorčević’s pair are *weakly separated*. This means that each point $x$ can be assigned an open neighbourhood $U_x$ so that for any two distinct points $x,y$ at least one of $x\notin U_y$ and $y\notin U_x$ holds.

## Proof

On the side with order $\preccurlyeq_d$ take $U_x=\{y:y\preccurlyeq_d x\}$. These are open neighbourhoods by construction. If distinct $x,y$ lay in one another's assigned sets, their coherent functions would have a first difference on their common domain at which each value was smaller than the other. This is impossible. $\blacksquare$

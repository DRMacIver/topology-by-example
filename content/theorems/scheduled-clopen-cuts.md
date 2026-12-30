---
name: A cofinal schedule supplies clopen neighbourhoods of nowhere dense sets
kind: general
concerns: {properties: [p-space, nodec]}
status: lean
lean: TopologyByExample.ColourGraph.clopen_schedule
---
## Statement

On an infinite set $D$ fix initial Boolean tests. Well order further
tests $r_j$, indexed by an order of cofinality greater than $|D|$.
Schedule each pair of subsets of $D$ cofinally often. At stage $j$
take as a base all sets specified by countably many answers to
initial and earlier modified tests. If the scheduled pair is a
nowhere dense set $E_j$ and an open superset $U_j$ in this topology,
use it. Otherwise put $(E_j,U_j)=(\varnothing,D)$. Add the test
$$
b_j(d)\iff d\in E_j\ \lor\ (d\in U_j\land r_j(d)).
$$

In the final topology each nowhere dense set has a clopen
neighbourhood inside each of its open neighbourhoods.

## Proof

For an open set in the final topology choose one basic neighbourhood
inside it for each of its points. Their prescriptions mention at most
$|D|$ stages altogether. Thus the set is already open from some stage on.

Given a nowhere dense set $E$ inside an open set $U$, apply this
observation both to $U$ and to $D\setminus\overline E$. The latter
remains dense in every earlier, coarser topology. Once both sets are
open, $E$ is nowhere dense. Wait for the next occurrence of $(E,U)$.
At that stage $\{d:b_j(d)\}$ is a clopen neighbourhood of $E$
contained in $U$. $\blacksquare$

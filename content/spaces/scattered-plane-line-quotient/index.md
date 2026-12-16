---
name: Scattered plane with one line collapsed
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.CHScattered.Single required_pos_ch
  module: TopologyByExample.Spaces.SetTheoretic.Bundle05
forms:
  subject: the scattered plane with one line collapsed
references:
  - source: juhasz-kunen-rudin-1976
    locator: §1, pp. 998–1001
    note: construction of the underlying refined topology
---
## Definition

Assume the continuum hypothesis. Give the plane $X=\mathbb R^2$ a finer scattered topology with a base of compact open sets in which the Euclidean closure of each closed set adds at most countably many points. Such a topology can be constructed as follows. Partition the plane into countably infinite layers indexed by the countable ordinals, and list all its nonempty countable subsets as $A_\gamma$ for $\gamma<\omega_1$. Give the first layer the discrete topology.

At stage $\alpha>0$ the earlier layers form a countable open subspace $X_{<\alpha}$. Exhaust $X_{<\alpha}$ by increasing finite unions of its compact open basic neighbourhoods, including a neighbourhood of each point eventually. For each new point $p$ and each $\gamma\leq\alpha$, consider the closure in $X_{<\alpha}$ of $A_\gamma\cap X_{<\alpha}$. If every Euclidean neighbourhood of $p$ meets this closure outside every member of the exhaustion, assign $p$ infinitely many earlier compact open sets meeting that closure. Interleave the requests for all pairs $(p,\gamma)$ at this stage in one sequence, visiting each pair infinitely often. At each choice take a set inside a Euclidean ball about $p$ of radius tending to zero, beyond the current exhaustion member. Advance the exhaustion to contain the set just chosen and advance by at least one step even when no choice is made. At $p$ use $\{p\}$ together with tails of its assigned sets as a neighbourhood base. Each such neighbourhood is compact because every neighbourhood of $p$ contains all but finitely many of its compact pieces. The choices escape each earlier basic neighbourhood and pieces for different new points are disjoint, so the basic neighbourhoods are clopen. The shrinking Euclidean balls give the refinement. The first occupied layer of any nonempty subspace contains a relatively isolated point.

For a nonempty closed set $F$ in the refinement, choose a countable Euclidean-dense subset $A_\gamma$ of $F$. Above a countable initial segment, every Euclidean limit point $p$ of $A_\gamma$ meets the construction's request because all points of $A_\gamma$ already lie in earlier layers, and every earlier exhaustion member is Euclidean compact and misses $p$. Consequently $p$ lies in the refined closure of $A_\gamma$, hence in $F$. The empty set already has empty closure. For each point of the countable difference $\overline F^{\mathrm{Eucl}}\setminus F$, choose a clopen neighbourhood missing $F$. The plane coordinate and the indicators of these neighbourhoods give a continuous map to a metrizable product. The inverse image of $\overline F^{\mathrm{Eucl}}\times\{0\}$ is exactly $F$. Thus every refined closed set is a zero set, giving perfect normality.

Write $A=\{0\}\times\mathbb R$ and $B=\{1\}\times\mathbb R$. If $H$ is clopen in the refinement, applying the closure condition to $H$ and its complement shows that its Euclidean boundary is countable. Outside that boundary, $H$ and its complement are relatively open. The plane minus a countable set is path connected, and each of the two vertical lines still has a point there. Thus no clopen set contains $A$ and misses $B$.

Let $q:X\to Y$ collapse $A$ to a single point $p_0$, with the quotient topology on $Y$.

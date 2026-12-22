---
value: true
status: lean
lean: TopologyByExample.CHScattered.Double.frechetUrysohnSpace
lean_proof: "TopologyByExample.CHScattered.Double.frechetUrysohnSpace required_pos_ch"
---
The refined plane $X$ is first countable: the points of the first layer are isolated, and every other point $p$ has a countable neighbourhood base of sets consisting of $p$ and a tail of its sequence of assigned sets. So $X$ is Fréchet–Urysohn, since [first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md). The lines $A=\{0\}\times\mathbb R$ and $B=\{1\}\times\mathbb R$ are disjoint and closed in $X$. The quotient map is the composite of the map collapsing $A$ and the map collapsing the image of $B$, which is closed. Both are [closed maps](../../theorems/collapsing-closed-set-frechet-urysohn.md), and [closed continuous images of Fréchet–Urysohn spaces](../../theorems/closed-image-frechet-urysohn.md) are Fréchet–Urysohn. $\blacksquare$

---
name: Long dispersion cone
construction: base
lean:
  type: TopologyByExample.LongDispersionCone
  module: TopologyByExample.Spaces.LongDispersionCone
---
## Definition

Equip $Y = \omega_1 \times \{0, 1\}^{\mathbb{N}}$ with the topology in which each slice $\{\alpha\} \times \{0, 1\}^{\mathbb{N}}$ carries the Cantor topology and basic neighbourhoods of $(\alpha, \mathbf{0})$ for $\alpha > 0$ also contain all slices $\{\gamma\} \times \{0, 1\}^{\mathbb{N}}$ with $\beta < \gamma < \alpha$ for some $\beta < \alpha$. Map $Y$ continuously onto the long ray $L = \omega_1 \times_{\mathrm{lex}} [0, 1)$ by sending $(\alpha, c)$ to $(\alpha, \tau(c))$ when $\tau(c) < 1$ and to $(\alpha + 1, 0)$ when $\tau(c) = 1$, where $\tau : \{0, 1\}^{\mathbb{N}} \to [0, 1]$ is the standard binary expansion map.

Endow $\{0, 1\}^{\mathbb{N}} \times Y$ with the fibre topology in which a set $U$ is open if for every $(x, y) \in U$ there exist open neighbourhoods $A \ni x$ in $\{0, 1\}^{\mathbb{N}}$, $B \ni y$ in $Y$, and $J \ni \psi(y)$ in $L$ such that $(\{x\} \times B) \cup ((A \setminus \{x\}) \times \psi^{-1}(J)) \subseteq U$. The **long dispersion cone** is the quotient collapsing the height-$\bot$ fibre to a single apex.

## Properties

The apex is a dispersion point, so the space is connected and biconnected. Every point has an open neighbourhood whose closure lies in a compact initial slab, making the space locally relatively compact, and every sequence stays within a compact initial slab, making it countably compact. Because the open initial slabs $\{r : \mathrm{height}(r) < (\alpha, 0)\}$ have no finite subcover, the space is not compact (and hence neither Lindelöf, metacompact, paracompact, $\sigma$-compact, nor $\sigma$-locally compact).

---
name: 'Nonempty interior of the saturation of a point'
kind: general
concerns:
  properties: [sigma-locally-finite-pi-base, almost-p-space]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.interior_saturation
---
## Statement

Let $X$ have a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).
If every $G_\delta$ set containing $x$ has nonempty interior, then
the saturation $\uparrow x$ of $\{x\}$ has nonempty interior.
Here $\uparrow x$ is the intersection of all open neighbourhoods of $x$.

## Proof

Write the $\pi$-base as a union of locally finite families
$\mathcal B_n$. Suppose $\uparrow x$ has empty interior. In each
$B\in\mathcal B_n$ choose $p_B\in B\setminus{\uparrow x}$. Then
$x\notin\overline{\{p_B\}}$, since some open neighbourhood of $x$
misses $p_B$. Put
$$
F_n=\bigcup_{B\in\mathcal B_n}\overline{\{p_B\}}.
$$
Each $F_n$ is closed. Indeed, a neighbourhood meeting only finitely
many members of $\mathcal B_n$ can be taken open, and then meets
only finitely many of the corresponding singleton closures. So the
union is locally a finite union of closed sets. But $\bigcup_n F_n$
is dense, meeting every member of the $\pi$-base. Its complement
would be a $G_\delta$ containing $x$ with empty interior. $\blacksquare$

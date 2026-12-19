---
name: Closed discrete kernels from a point-countable cover
kind: general
concerns:
  properties: [van-douwen-d-space, meta-lindelof, core-compact]
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_pointCountable_wayBelow
references:
  - {source: gruenhage-2011-d-spaces, locator: "Section 4", note: "The sticky set method for constructing closed discrete kernels."}
---
## Statement

Suppose each point of $X$ specialises to a closed point. Let
$\mathcal V$ be a point-countable open cover of $X$ such that each
member is [way below](../properties/core-compact.md) $X$. Then $X$
is a [D-space](../properties/van-douwen-d-space.md) in the sense of
van Douwen.

## Proof

Shrink each assigned open neighbourhood $N(x)$ into a chosen member
of $\mathcal V$ containing $x$. A kernel for the smaller neighbourhoods
will work for the original assignment. Write $N[D]=\bigcup_{d\in D}N(d)$.

Call $D$ *sticky* if $N(x)\cap D\ne\varnothing$ implies $x\in N[D]$.
Consider sticky sets $D$ of closed points such that $N(d)\cap D$ is
finite for every $d\in D$. Each is closed discrete. Outside $N[D]$
the assigned neighbourhood misses $D$, and inside $N[D]$ some open
neighbourhood meets $D$ in only finitely many closed points.

Order these sets by extension, allowing new points only outside
$N[D]$. The union of a chain is sticky, since a point witnessing
an intersection already belongs to one member. At each selected
point the intersection with its assigned neighbourhood stays unchanged
once the point has been included. The union therefore bounds the chain.
Take a maximal $D$ by Zorn's lemma.

If $N[D]\ne X$, its closed complement contains a closed point $p$.
We build an extension starting with $E_0=\{p\}$. For each $d$ list
the members of $\mathcal V$ containing $d$, repeating terms if needed.
At stage $n$, for each $d\in E_n$ consider the first $n+1$ members
of this list. For each such member $V$, cover its intersection with
$$R_n=X\setminus N[D\cup E_n]$$
by the assigned opens of finitely many closed points of $R_n$.
Indeed the assigned opens of all closed points in $R_n$ cover it
by the specialisation hypothesis. Adjoin the complement of $R_n$
and use that $V$ is way below $X$. Add the finitely many chosen
points to $E_n$ to obtain $E_{n+1}$.

Now $D\cup\bigcup_n E_n$ is sticky. If $N(x)$ meets some $E_n$ at
$d$, the chosen cover member containing $N(x)$ occurs on the list
at $d$ and is eventually covered. Points already selected see no
later additions in their assigned neighbourhoods. This gives a strict
extension of $D$, a contradiction. $\blacksquare$

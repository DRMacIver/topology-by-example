---
value: false
status: lean
lean: TopologyByExample.GolombLadder.not_t25Space
---
The [closures of any two nonempty open subsets of $X$ meet](../golomb-space/results/closures-meet.md). Let $x$ and $y$ be distinct points of $X$, and consider the points $(\varnothing,x)$ and $(\varnothing,y)$ of $Y$, where $\varnothing$ is the empty index. Let $A$ and $B$ be open neighbourhoods of these points in $Y$. We show that the closures of $A$ and $B$ in $Y$ meet.

The topology of $Y$ is coarser than the auxiliary topology. So $A$ and $B$ are open in the auxiliary topology, and it suffices to show that their closures in this topology meet. There are open neighbourhoods $V$ of $x$ and $W$ of $y$ in $X$ and sets $N,N'\in\mathcal U$ such that $(t,v)\in A$ for $t=(*,n)$, $n\in N$ and $v\in V$, and $(t,w)\in B$ for $t=(*,n)$, $n\in N'$ and $w\in W$. Choose $n\in N\cap N'$, put $t=(*,n)$, and choose a point $v\in\overline V\cap\overline W$.

Then $(t,v)$ is in the closure of $A$. Indeed, let $O$ be an open neighbourhood of $(t,v)$. There is a neighbourhood $E$ of $v$ in $X$ such that $(t^\frown(*,m),e)\in O$ for all $e\in E$ and all $m$ in some member of $\mathcal U$. Choose $e\in E\cap V$. Since $(t,e)\in A$ and $A$ is open, $(t^\frown(*,m),e)\in A$ for all $m$ in some member of $\mathcal U$. The two members of $\mathcal U$ have a common element $m$, and then $(t^\frown(*,m),e)\in O\cap A$. In the same way $(t,v)$ is in the closure of $B$. $\blacksquare$

---
name: Countable extent of the ambient walk space
status: lean
lean: TopologyByExample.DowkerAlephTwo.countableExtent_walkSpace
order: 20
---
## Statement

The [walk space](../index.md) $\omega_2\times\mathbb Z$ has countable extent.

## Proof

Let $D$ be closed discrete. Fix an integer $j$. The set
$A_j=D\cap(\omega_2\times\{j\})$ is closed because every subset of $D$
is closed. Its first projection is bounded. Indeed, fix $\delta\in E$.
For each $k\ne j$ choose a basic neighbourhood $G(\delta,k,\gamma_k)$
missing $A_j$. Since $\delta$ has uncountable cofinality there is a
common upper bound $\gamma<\delta$ for these $\gamma_k$. For
$\gamma<\xi<\delta$ put $k=j-\rho_2(\xi,\delta)$. This differs from $j$
since the walk has positive length, so $(\xi,j)\in G(\delta,k,\gamma_k)$
and $(\xi,j)\notin A_j$. Thus no $\delta\in E$ is a limit point of
the projection. An unbounded projection would have a closed unbounded
set of limit points in $\omega_2$, contradicting stationarity of $E$.

Every initial piece $L_\beta=[0,\beta]\times\mathbb Z$ is Lindelöf,
by induction on $\beta<\omega_2$. At zero, at successor ordinals
and at limits of countable cofinality, use the countable top fibre
and at most countably many earlier pieces. At $\beta\in E$ choose one
member of an open cover about each $(\beta,k)$. As above, take a common
bound $\gamma<\beta$ for the corresponding neighbourhood bounds. The
chosen members cover every $(\xi,j)$ with $\gamma<\xi<\beta$ by using
$k=j-\rho_2(\xi,\beta)$. Cover the remainder using the induction
hypothesis on $L_\gamma$.

Each $A_j$ is therefore closed discrete in a Lindelöf initial piece,
so is countable. Taking the union over $j$ proves $D$ countable.
$\blacksquare$

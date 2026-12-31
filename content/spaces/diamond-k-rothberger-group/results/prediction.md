---
name: 'Predicting tables on the active coordinates'
status: lean
lean: TopologyByExample.Alpha.DiamondGroup.agenda
order: 4
---
## Statement

Use the row and column tags of the [group](../index.md). At stage
$\alpha<\omega_1$ the *old* tags are the initial tags together with
the ordinal tags from stages $\beta<\alpha$. A code is old if it
uses only old rows. A cylinder is specified by finitely many columns
and a set of allowed restrictions to them. It is old if those columns
are old.

Under [diamond](../../../axioms/diamond.md) there are two lists of
tables, one table of each kind for every $\alpha<\omega_1$.

* $C_\alpha(n,E)$ is a cylinder for each $n\in\mathbb N$ and finite
  set of row tags $E$.
* $T_\alpha(n,D)$ is a code for each $n\in\mathbb N$ and finite
  set of column tags $D$.

For every table $C$ of the first kind there is a stage $\alpha$
where $C_\alpha$ agrees with $C$ on all pairs $(n,E)$ with $E$ old,
and all those answers are old. The same assertion holds independently
for tables $T$ of the second kind.

## Proof

Treat either kind of table. Diamond
[implies CH](../../../theorems/diamond-implies-ch.md). Hence the
possible answers form a set of size at most $\aleph_1$. For codes
this uses $|P|=\mathfrak c$ and finite lists. For cylinders there
are $\aleph_1$ choices of finite support and finitely many patterns
on each support.

At each stage $\beta$ enumerate the finite old input sets as
$D_{\beta m}$ for $m\in\mathbb N$. Fix an injection of all tuples
$(n,m,\beta,v)$ into $\omega_1$, where $v$ ranges over possible
answers. Given a table $T$, encode the graph of
$(n,m,\beta)\mapsto T(n,D_{\beta m})$ by this injection.

There is a closed unbounded set of nonzero limit ordinals $\alpha$
such that for all $\beta<\alpha$ every true graph entry at $\beta$
has its code below $\alpha$ and its answer is old at $\alpha$.
Indeed for each $\beta$ choose an ordinal $f(\beta)$ above all
those countably many codes and all ordinal tags in the corresponding
answers. Limit ordinals closed under $f$ form a closed unbounded set.
Closure follows by taking suprema. For unboundedness start above
any given bound and iterate countably often, each time passing
strictly above the current ordinal and all $f$-values below it.

At stage $\alpha$ read a proposed answer to $(n,D)$ from any entry
of the diamond guess coding $(n,m,\beta,v)$ with $\beta<\alpha$
and $D_{\beta m}=D$. Use a fixed default if there is no such entry.

Some $\alpha$ in the closed unbounded set guesses the graph exactly
below $\alpha$. Every finite old input at this limit stage was
already old at some earlier stage, by finiteness. Its correct entry
is present, every proposed answer is correct, and the answer is old.
$\blacksquare$

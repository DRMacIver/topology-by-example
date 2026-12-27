---
name: 'Products with a space having a countable network'
order: 7
status: lean
lean: TopologyByExample.Leptin.lindelof_network
---
## Statement

If $M$ has a countable network, then $M\times Y$ is Lindelöf.

## Proof

Fix an open cover of $M\times Y$ and a countable network for $M$.
For each network member $B$, finite row set $R$ and finite set $T$
of cells in those rows, make the following choice whenever possible.
Choose a countable set $L$ of cells in the rows $R$ and a cover member
containing every $(m,x)$ with $m\in B$ and
$$
\{\text{occupied cells of }x\}\cap L=T\cap L.
$$

Start with $S_0=\varnothing$. From $S_n$ form $S_{n+1}$ by adjoining
all chosen $L$ for $T\subseteq S_n$. At each step there are only
countably many choices, so $S=\bigcup_n S_n$ is countable. Whenever
$T\subseteq S$ is finite, the corresponding chosen tests lie in $S$.
Retain the countably many cover members used in these choices.

For $(m,x)$ let $y$ be $x$ truncated to $S$. A cover member about
$(m,y)$ contains $B\times W(y,R,A)$ with $m\in B$. Take $T$ to
consist of all occupied cells of $y$ in the rows $R$. A choice was
possible for this triple, as witnessed by $R\times A$. Its chosen
test lies in $S$, so $x$ agrees with $y$ on that test. Hence a
retained member covers $(m,x)$. $\blacksquare$

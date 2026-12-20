---
name: A tree of plays for products with a strategic factor
kind: general
status: lean
lean: TopologyByExample.CoverGames.Rule.tree
concerns:
  operators: [product]
  properties: [strategically-menger, strategically-rothberger, menger, rothberger, lindelof]
references:
  - source: dias-scheepers-2015-selective
    locator: 'Preprint, §§4–5, especially Proposition 5.1 and Corollaries 4.6 and 5.4'
---
## Statement

Play the [ordinary game with nonempty open covers](scheduled-upper-vietoris.md).
Suppose the second player has a winning full-history strategy on $X$
using one choice per turn, or finitely many per turn. On $Y$ suppose
the second player has a winning rule for the same response size or
for at most countably many choices per turn, seeing the history or
the whole sequence. Then on $X\times Y$ the second player has a
winning rule with the response size and information from $Y$.

## Proof

If either factor is empty, choose any member of each offer. Otherwise
index simulations by addresses $a\in\mathbb N$. At each address run
one play on $Y$, keeping a fixed finite history of offers on $X$.
Address zero starts with empty history.

*One turn.* Given a product cover $\mathcal W$, for each $y\in Y$
form the cover of $X$ by all open $U$ for which
$U\times V\subseteq W$ for some open $V\ni y$ and $W\in\mathcal W$.
Use the strategy on $X$ after the stored history. For its finitely
many choices take witnessing rectangles and intersect the vertical
neighbourhoods, taking $Y$ for an empty intersection. This gives
$V_y\ni y$. Offer $\{V_y:y\in Y\}$ in the local play on $Y$.
For each selected neighbourhood take one representing $y$ and return
the corresponding members of $\mathcal W$. Create a child address
with the $X$-cover for this $y$ appended to the stored history.
The total reply is of the prescribed size.

*Scheduling.* Use a bijection $(a,j)\mapsto\langle a,j\rangle$ from
$\mathbb N^2$ to $\mathbb N$ increasing in each coordinate and at least
both coordinates, for example by ordering by sum and then first
coordinate. Slot $j$ at address $a$ is turn $\langle a,j\rangle$.
Child $i$ of turn $n$ has address $\langle n,i\rangle+1$.
Index the selected neighbourhoods by distinct natural numbers, fixing
choices in advance. For each unused index append the fixed cover
$\{X\}$ to the parent history.
Every child address exceeds the creating turn, so recursion on addresses
works even when local selections see the entire sequence. With history
alone the responses are causal because the slots are increasing.

*Coverage.* For $(x,y)$ follow from the root a selected neighbourhood
containing $y$ at each address. The successive appended covers form a
play on $X$. Its strategy eventually selects an open set containing
$x$. The corresponding product reply contains a member covering
$(x,y)$. $\blacksquare$

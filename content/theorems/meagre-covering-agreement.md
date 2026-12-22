---
name: The covering number of category and agreement of functions
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.hasCommonMatch_iff
references:
- source: fremlin-2008-measure-theory-5
  locator: Chapter 52, §522S(b)
---
## Statement

For a cardinal $\kappa$, the following are equivalent.

1. $\kappa$ is less than the [covering number of the meagre ideal](../axioms/meagre-covering-aleph-one.md) $\operatorname{cov}(\mathcal M)$.
2. For every family of at most $\kappa$ functions $\mathbb N\to\mathbb N$ there is one function $g:\mathbb N\to\mathbb N$ that agrees with each of them somewhere. The coordinate of agreement may depend on the function.

## Proof

*From the covering bound to agreement.* For a given $f$ the functions differing everywhere from $f$ form a closed nowhere dense set in Baire space. Indeed, outside any finite prescription we can still arrange an agreement. Fewer than $\operatorname{cov}(\mathcal M)$ such sets cannot cover Baire space.

*From agreement to the covering bound.* Assume 2. By the Baire category theorem we may take $\kappa$ infinite. Think of the functions as rows of a table, one column for each natural number. We may use a different countable alphabet in each column by coding its symbols as natural numbers. We can require each chosen symbol to occur in its column, replacing unused codes arbitrarily. We consider nonempty tables.

**Agreement on prescribed domains.** Give each row an infinite set of permitted columns. We can require the agreement with each row to occur in a column it permits. To see this, form a new table. In column $n$ of the new row put the finite graph of the original row on its first $n+1$ permitted columns. Choose one graph per column of the new table so as to agree somewhere with every new row. From the graph chosen at $n$ retain just one pair, using a first coordinate different from those retained earlier. There are $n+1$ choices and at most $n$ exclusions. These pairs give consistent choices in the original table and preserve a permitted agreement with every row. Fill the remaining columns arbitrarily.

**Choosing cut points.** Given at most $\kappa$ nondecreasing functions $v_i:\mathbb N\to\mathbb N$, there is a strictly increasing $g$ with $g(0)>0$ such that for each $i$,
$$
v_i(g(n))\le g(n+1)
$$
for infinitely many $n$. Apply the preceding paragraph to the rows $k\mapsto v_i^k(k)$, where the exponent denotes iteration. Repeat each row once for each tail of $\mathbb N$, taking that tail as the permitted domain. This gives $b$ agreeing infinitely often with every row. Choose $g$ strictly increasing with $g(k)>b(k)$ everywhere. If the displayed inequality failed from $N$ onwards for some $i$, choose $k\ge g(N)$ with $b(k)=v_i^k(k)$. Iterating the failures and using monotonicity gives
$$
g(k)\le g(N+k)\le v_i^k(k)=b(k),
$$
a contradiction.

**Avoiding closed nowhere dense sets.** Take at most $\kappa$ meagre sets in Baire space. Cover them by at most $\kappa$ closed nowhere dense sets $F_i$. We can suppose the family is nonempty. Enumerate all finite words as $(s_j)$ with $s_0$ empty. For each $i,j$ take a proper extension $s_{u_i(j)}$ of $s_j$ whose cylinder misses $F_i$. Choose cut points for
$$
v_i(m)=1+\max\bigl(\{0\}\cup\{u_i(j):j<m\}\bigr).
$$
In column $n$ of row $i$ put the finite list of the $u_i(j)$ for $j<g(n)$. Permit just the columns where $v_i(g(n))\le g(n+1)$. Select one list per column with a permitted agreement for every row.

Starting with $s_0$, suppose the current word at step $n$ is $s_j$ with $j<g(n)$. Read entry $j$ of the chosen list as the index of the next word if it is below $g(n+1)$. Otherwise keep the current word. Each change extends the word, and a permitted agreement with row $i$ forces an extension whose cylinder misses $F_i$. Any infinite sequence extending the whole chain therefore avoids all the original sets. This proves 1. $\blacksquare$

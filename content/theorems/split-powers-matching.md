---
name: 'Matching prescribed dense sets in open subsets of countable powers'
kind: general
concerns: {properties: [compact, t2, countable-dense-homogeneous]}
status: lean
lean: TopologyByExample.SplitPower.Tests.Schedulable.partners
---
## Statement

Let $X$ be compact Hausdorff with a family $(b_j)_{j\in J}$ of
continuous maps to $\{0,1\}$ separating its points.
Suppose that for every countable $S\subseteq X$ there are
$H\supseteq S$ and $t:J\to\mathbb N$ with the following properties.

* Any two points of $H$ can be carried one to the other by a
  homeomorphism of $X$ preserving $H$.
* Each $x\in H$ has arbitrarily small clopen neighbourhoods $B$
  such that each $y\in H\cap B$ is the image of $x$ under such a
  homeomorphism fixing $X\setminus B$ pointwise.
* At each $x\in H$, for every $n$, there is a neighbourhood of $x$
  in $X$ on which all the $b_j$ with $t(j)\leq n$ are constant.

Let $I$ be countable, $W$ open in $X^I$, and $D,E$ countable
subsets of $W$. Suppose $R\subseteq D\times E$ is such that every
point on each side has a dense set of partners in $W$. Then there
is a homeomorphism $f$ of $X^I$ fixing $X^I\setminus W$ pointwise
such that $f[D]=E$ and $(d,f(d))\in R$ for all $d\in D$.

## Proof

The construction matches one more point at each step and makes
both the homeomorphisms and their inverses stabilise on every
binary coordinate.

*Preparing the product.* Use as $S$ all entries of tuples in
$D\cup E$. This is countable. In $H^I$ the first two hypotheses
hold for the product. For the local assertion take a basic clopen
box around the point, using the prescribed clopen neighbourhoods
in the finitely many restricted coordinates. To reach a point
of $H^I$ in the box, take local moves there and global moves in
all other coordinates. The product map preserves the box, so use
it on the box and use the identity elsewhere.

Write $I$ as an increasing union of finite sets $I_n$. At step
$n$ protect all tests $b_j(x_i)$ with $i\in I_n$ and $t(j)\leq n$.
They are simultaneously constant on a neighbourhood of each
point of $H^I$, by taking a neighbourhood in each of finitely
many factors.

*Extending a finite match.* Start with the identity and no pairs.
Suppose $h$ preserves $H^I$, fixes the exterior of $W$ and carries
each of finitely many matched points to its chosen partner. For
an unmatched $d\in D$, take a neighbourhood of $h(d)$ in $W$
missing all previous targets. Shrink it so that all protected tests
are constant there and also constant on its preimage under $h$.
This is possible because $h(d)$ and $d$ both belong to $H^I$.

Inside it take a clopen box about $h(d)$ as above. By the density
hypothesis it contains an allowed partner of $d$. Use the local
move $k$ to send $h(d)$ there, replacing $h$ by $kh$. This keeps
all previous pairs. The protected tests agree on $kh(x)$ and
$h(x)$ for all $x$. They also agree on $h^{-1}k^{-1}(x)$ and
$h^{-1}(x)$, by the condition on the preimage. To reach an
unmatched $e\in E$ apply this step to $h^{-1}$ and the transposed
relation, then invert.

*Passing to the limit.* If both sets are empty use the identity.
Otherwise list the requests from the two sides together, with
repetitions if needed. Leave the map unchanged at a request that
is already met. This gives homeomorphisms $h_n$ such that each
binary test eventually stabilises as a function on the whole
space, both after $h_n$ and after $h_n^{-1}$.

The binary tests embed the compact power as a closed subset of
a binary cube. Thus $h_n$ and $h_n^{-1}$ have pointwise limits
$f,g$ in the power. Both are continuous since each test of either
limit agrees with the corresponding test of a fixed continuous
map. For a test $b$ choose $N$ with $b h_n=b h_N$ for $n\geq N$.
Then $b h_N(h_n^{-1}(x))=b(x)$ for $n\geq N$, so
$b f(g(x))=b(x)$. The same argument with the inverse maps gives
$b g(f(x))=b(x)$. The tests separate points, so $f,g$ are
inverse. Each pair is retained from the step at which it was
matched, and every map fixed the exterior of $W$. $\blacksquare$

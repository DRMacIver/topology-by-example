# Powers of the pseudo-arc

The binary theorem and the compact family theorem are the inputs. Here
$P$ denotes the pseudo-arc. The goal is to determine the homeomorphisms
of its powers without assuming anything about the image of the diagonal.

## An axis and a factor

Take a continuous operation $F:P^I\to P$ which fixes constants.
Fix $p\ne q$. The vectors which equal $q$ on a finite set of coordinates
and $p$ elsewhere converge to the constant vector $q$ as the finite set
increases. On one of them $F$ therefore differs from $p$. Replacing
$q,p$ by variables $x,y$ yields a binary operation which must be the
first projection. In particular, on the chosen finite set we can write
$x$, leave $p$ everywhere else, and get $x$ back.

Split off one coordinate of this set and vary it independently while the
others vary together. This again gives a binary idempotent operation.
Either the single coordinate suffices or it may be discarded. We obtain
an axis on which the operation is the identity. The compact connected
family obtained by varying the remaining inputs has every member equal
to the identity. Thus $F$ is a projection.

Now let $Y=\prod Y_i$ with all factors compact and connected and let
$s:P\to Y$, $r:Y\to P$ be continuous with $rs=1$. Apply the projection
theorem to $(x_i)\mapsto r((s_i(x_i)))$. For some $i$, setting the
$i$th input to $s_i(x)$ and all others to $s_j(p)$ gives output $x$.
Varying the latter inputs over $Y$ again gives a compact connected family
of maps of $P$. In particular $r(y)=x$ whenever $y_i=s_i(x)$. Hence
$s_i$ has a continuous left inverse. The responsible coordinate is unique
since conditions on two distinct coordinates can be met simultaneously.

## A homeomorphism between powers

Take $e:P^I\to P^J$ a homeomorphism. Fix $b\in P^J$ and $j\in J$.
Apply the factor assertion to $r=e_j$ with section
$x\mapsto e^{-1}(b[j:=x])$. Write $i$ for the resulting coordinate,
$S(x)=e^{-1}(b[j:=x])_i$ and $c=e^{-1}(b)$. Apply it in reverse to
$(e^{-1})_i$ using $x\mapsto e(c[i:=x])$ and obtain $k\in J$. If
$k\ne j$, the $k$th coordinate of $b[j:=x]$ is fixed, equal to that of
$e(c[i:=c_i])$. Thus $S$ is constant, contradicting $r s=1$ and the
factor assertion. So $k=j$. Writing $T(x)=e(c[i:=x])_j$, the two factor
assertions give $TS=ST=1$. Consequently $T$ is a homeomorphism and
$e(y)_j=T(y_i)$ for every $y$. Different output coordinates use distinct
inputs by surjectivity, and each input must occur by injectivity.

This proves rigidity for the whole product. Bellamy's question
TBE-OP-1615 concerns arbitrary subcontinua of finite powers. The
argument gives a copy in any subspace admitting a split map to $P$,
but does not supply such a map in general.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.

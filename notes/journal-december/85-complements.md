# Complementary T₁ topologies

## Search and credit

Read Evgenii Pavlov's four original Watson modules, his awards 0623 and 2124 and the catalogue versions of Watson's Problem 1(1) in Pearl (p. 102) and the Steprāns–Watson Problem 95 in Watson's Wishes (p. 64). All were contributed as proofs directed by Pavlov with GPT-6 in PR #1134. The linked matrix and cardinality results come from the main library. Consulted the earlier discussion of weak P-points in Journal 52.

Searched zbMATH Open for complementary topologies, Watson with complementary, complementary under 54A10 and weak P-points. Crossref bibliographic queries for Steprāns–Watson and Błaszczyk–Tkachenko agree with the journal records. Relevant items include Anderson (Zbl 0214.49404), Steprāns and Watson (0831.54001, DOI 10.1090/S0002-9939-1995-1301530-9), Błaszczyk and Tkachenko (1373.54001), Kunen (0435.54021) and van Mill (0496.54022). Checked the summary of 0831.54001. Direct access to the AMS PDF was denied and OpenAlex rate-limited the further queries, so the records do not establish priority.

## Informal proofs before formalisation

Let X have infinite cardinality κ. In a family with pairwise discrete joins and exactly the cofinite common opens, each member has a nonempty open with infinite complement except possibly a single member. Two exceptions would have join at most cofinite, not discrete. Distinct chosen opens are forced by the common-open condition. This bounds the size by 2^κ.

Here is a second bound, useful on much larger sets. Embed the naturals into X with proper range D. At most one member can have D closed since its complement is nonempty and not cofinite. For all other members choose a point outside D in the closure of D. Record this point together with the collection of traces of its neighbourhoods on the enumerated D. A collision would allow us to take neighbourhoods in two topologies at that same point with intersection the singleton. The traces of both neighbourhoods would be traces of neighbourhoods in the first topology, hence have nonempty intersection. This contradicts disjointness of the traces. Assign the exceptional member a point in D. There are at most κ times 2^𝔠 records, so for κ at most 2^𝔠 the upper bound is 2^𝔠.

Pavlov's construction extends to X whenever κ^ℵ₀ = κ and κ ≤ 2^𝔠. Keep the index set P(ℝ), so the index does not depend on X. Use each countably infinite subset of X as a block label, each finite test and trace on the reals, and one spare parameter from X. There are at most κ codes, and each prescribed finite Boolean cell avoiding one index has uncountably many representatives in every block. The number of index and label pairs is at most 2^𝔠. Thus weak P-points can be chosen on X with their prescribed supports by the same recursion. Separate two countable families of them on the closure of a point under the support operation. Opposite cells then give singleton intersections. Any common nonempty open omitting a block would have to meet that block by an ultrafilter test in the other topology. These are the arguments of the original solution with only the cardinal bounds on the codes and the assignments changed.

## An elementary lower bound for every infinite cardinal

The bibliographic records and Problem 95 give Anderson's lower bound of κ on κ. Here is a tree proof to supply that bound internally, including at singular cardinals. In combination with the neighbourhood trace theorem it settles the entire interval κ ≥ 2^𝔠.

Let I be infinite of size κ. Use as ground set the tree of finite words in I × I × ℕ, of cardinality κ. Write words in reverse, adding children at the front. A child (i,j,n)x has direction i and colour j. The root has no colour. The topology for i requires, at each x in an open U, all but finitely many children of direction i and colour other than i to be in U. At a point of colour i it also requires all but finitely many points outside the subtree rooted there whose colour is not i (including the uncoloured root when outside). These requirements are preserved by unions and finite intersections and hold for cofinite sets.

At x take x itself and all points of colour different from i in subtrees through a child of direction i. If x has colour i also add every point of colour different from i outside its subtree. This is open. Indeed, the only point of colour i it can contain is x. Children of points in the selected subtrees stay within them. A child of a point outside the whole subtree could enter it only at x itself. For two directions i,j at most one neighbourhood includes points outside the subtree and the different first directions give disjoint parts inside except for x. Hence their join is discrete.

If U is nonempty and common, let x lie in it. There are two distinct children of x of direction j and colour i in U, since only a finite error is allowed on the infinitely many possible last coordinates. Outside each of the two disjoint subtrees all but finitely many points of colour different from i are in U. Thus U misses only finitely many points of colour different from i. Interchange i and j to conclude. Restriction and transport along bijections prove the lower bound on every infinite X, so we get an exact spectrum also for κ ≥ 2^𝔠 with no exponent assumption.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.

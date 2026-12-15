# Preserving the countable power bound

In every transitive ground write OldBound for the statement that for each
uncountable cardinal κ there is an injection of the functions ω→κ into κ⁺.
GCH yields this by regularity of κ⁺ and GCH power arithmetic below κ⁺.
Forcing adds no ordinals. A cardinal κ of an extension is still a cardinal
of its ground, since old injections remain injections. Moreover its old
successor cannot be larger than the new one. Otherwise minimality would
give an old injection from the new successor to κ, which is impossible.
Thus every countably closed forcing preserves OldBound because there are no new
ω→κ functions, and we can use the old injection.

In a ccc extension restrict to uncountable cardinals κ above its continuum.
For every f:ω→κ in the extension there is in the ground an ω-indexed
family of countable subsets of κ covering its values pointwise, by the
countable approximation lemma. Their union S is countable and nonempty.
In the ground enumerate S by an ω-sequence g:ω→κ. In the extension choose
t:ω→ω with f = g ∘ t. Thus a single composition map from the product of the
old ω→κ space with the new ω→ω space covers all new ω→κ functions.
The old space has size at most κ⁺ by the ground hypothesis. The latter
space injects by taking graphs into the powerset of ω×ω, hence into the
new reals and in turn κ. Cardinal multiplication shows the bound κ⁺.

For the formal sentence take every internal cardinal κ above ω with an
injection from the internal powerset of ω and no reverse injection.
Require an injection of the internal ω→κ functions into the model's
successor cardinal. In the ambient universe cardinal comparison and
cardinality of the function graph set identify exactly CountablePowerBound.

Equivalently, use g to index the union of all extension function spaces
ω→ran g. Each of those has size at most continuum by an injection of its
range into ω. This version avoids choosing a particular t.

Written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.

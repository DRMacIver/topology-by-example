/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Morita.Balogh.Cardinals
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.SparseTwin080

/-!
# `TopologyByExample.Theorems.SparseTwin077`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.Morita.Balogh.MoritaPAbstract
section _Consolidated_001

/-!
# A criterion for Morita P-spaces on `C × ω₁` (Balogh's Lemma 2.3)

Let `C` be a set and let `t` be a topology on `C × ω₁`; it need not be the product topology (no
topology on `C` is assumed). Suppose that

* (orderly) for every `t`-open set `U` and every `c : C`, the column trace
  `{μ | (c, μ) ∈ U}` is open in the order topology of `ω₁`, and
* (Gδ) for every `Y ⊆ C`, the set `Y × ω₁` is the intersection of countably many `t`-open sets.

Then `(C × ω₁, t)` is a Morita P-space (`isMoritaPSpace_of_orderly_of_isGδ`).

The proof follows Z. Balogh's proof of Lemma 2.3. Given an increasing family `U σ` of open sets
indexed by finite sequences, put `Y σ := {c | {c} × ω₁ ⊆ U σ}`. Applying (Gδ) to the complement
of `Y σ` writes `Y σ × ω₁` as a countable union of closed sets `K σ j`. Then
`F σ := ⋃ {K τ j | τ a prefix of σ, j ≤ |σ|}` is a finite union of closed sets, hence closed,
and lies in `U σ` by monotonicity. If the sets `U (ψ ↾ n)` cover the space, then on each column
`{c} × ω₁` they trace an increasing sequence of open sets covering `ω₁`; by countable compactness
of `ω₁` (`exists_eq_univ_of_monotone` in `Balogh.Omega1Top`) one of them is the whole column,
and the sets `F (ψ ↾ n)` then cover the column too. This is a routine abstraction of the
published argument, not a new result.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, Definition 2.2 and Lemma 2.3.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Morita.Balogh

/-- The initial segments of an infinite sequence increase in the prefix order. -/
theorem ofFn_isPrefix_ofFn {I : Type} (ψ : ℕ → I) {n m : ℕ} (h : n ≤ m) :
    (List.ofFn fun i : Fin n => ψ i) <+: List.ofFn fun i : Fin m => ψ i := by
  induction m, h using Nat.le_induction with
  | base => exact List.prefix_refl _
  | succ m _ ih =>
    refine ih.trans ?_
    rw [List.ofFn_succ', List.concat_eq_append]
    exact List.prefix_append _ _

/-- **Balogh's Lemma 2.3, abstract form.** Let `t` be a topology on `C × ω₁` (not necessarily the
product topology) such that every `t`-open set traces on each column `{c} × ω₁` to a set open in
the order topology of `ω₁`, and such that `Y × ω₁` is a countable intersection of `t`-open sets
for every `Y ⊆ C`. Then `(C × ω₁, t)` is a Morita P-space. -/
theorem isMoritaPSpace_of_orderly_of_isGδ {C : Type} (t : TopologicalSpace (C × Omega1))
    (horderly : ∀ U : Set (C × Omega1), IsOpen[t] U → ∀ c : C, IsOpen {μ | (c, μ) ∈ U})
    (hGδ : ∀ Y : Set C, ∃ G : ℕ → Set (C × Omega1),
      (∀ n, IsOpen[t] (G n)) ∧ ⋂ n, G n = Y ×ˢ univ) :
    @IsMoritaPSpace (C × Omega1) t := by
  intro I U hU hmono
  -- `Y σ`: the columns contained in `U σ`.
  set Y : List I → Set C := fun σ ↦ {c | ∀ μ, (c, μ) ∈ U σ} with hY
  -- Each `Y σ × ω₁` is a countable union of closed sets.
  have hK : ∀ σ, ∃ K : ℕ → Set (C × Omega1),
      (∀ j, IsClosed[t] (K j)) ∧ ⋃ j, K j = Y σ ×ˢ univ := by
    intro σ
    obtain ⟨G, hGo, hG⟩ := hGδ (Y σ)ᶜ
    refine ⟨fun j ↦ (G j)ᶜ, fun j ↦ @IsOpen.isClosed_compl _ t _ (hGo j), ?_⟩
    rw [← compl_iInter, hG]
    ext ⟨c, μ⟩
    simp
  choose K hKc hKU using hK
  have hKsub : ∀ σ j, K σ j ⊆ U σ := by
    intro σ j x hx
    have hx' : x ∈ Y σ ×ˢ univ := hKU σ ▸ mem_iUnion.2 ⟨j, hx⟩
    exact hx'.1 x.2
  refine ⟨fun σ ↦ ⋃ τ ∈ {τ | τ <+: σ}, ⋃ j ∈ Iic σ.length, K τ j, fun σ ↦ ⟨?_, ?_⟩, ?_⟩
  · -- `F σ` is a finite union of closed sets.
    have hfin : {τ | τ <+: σ}.Finite :=
      σ.inits.finite_toSet.subset fun τ h ↦ (List.mem_inits τ σ).2 h
    exact @Set.Finite.isClosed_biUnion _ _ t _ _ hfin fun τ _ ↦
      @Set.Finite.isClosed_biUnion _ _ t _ _ (finite_Iic _) fun j _ ↦ hKc τ j
  · -- `F σ ⊆ U σ` by monotonicity.
    simp only [iUnion_subset_iff]
    intro τ hτ j _
    exact (hKsub τ j).trans (hmono τ σ hτ)
  · -- The covering property, via countable compactness of each column.
    intro ψ hcov
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨c, μ⟩ := x
    set V : ℕ → Set Omega1 := fun n ↦ {ν | (c, ν) ∈ U (List.ofFn fun i : Fin n => ψ i)}
    have hVo : ∀ n, IsOpen (V n) := fun n ↦ horderly _ (hU _) c
    have hVm : Monotone V := fun n m h ν hν ↦ hmono _ _ (ofFn_isPrefix_ofFn ψ h) hν
    have hVc : ⋃ n, V n = univ := by
      refine eq_univ_of_forall fun ν ↦ ?_
      have : (c, ν) ∈ ⋃ n, U (List.ofFn fun i : Fin n => ψ i) := hcov ▸ mem_univ _
      simpa [V] using this
    obtain ⟨m, hm⟩ := exists_eq_univ_of_monotone hVo hVm hVc
    have hcY : c ∈ Y (List.ofFn fun i : Fin m => ψ i) := fun ν ↦ by
      have : ν ∈ V m := hm ▸ mem_univ ν
      exact this
    have hxK : (c, μ) ∈ ⋃ j, K (List.ofFn fun i : Fin m => ψ i) j := by
      rw [hKU]
      exact ⟨hcY, mem_univ _⟩
    obtain ⟨j, hj⟩ := mem_iUnion.1 hxK
    refine mem_iUnion.2 ⟨max j m, ?_⟩
    simp only [mem_iUnion, mem_ofPred_eq, mem_Iic, List.length_ofFn]
    exact ⟨_, ofFn_isPrefix_ofFn ψ (le_max_right j m), j, le_max_left j m, hj⟩

end TopologyByExample.Morita.Balogh

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.Morita.Balogh.Setup
section _Consolidated_002

/-!
# Balogh's nonshrinking-cover spaces: the construction

For a cardinal `κ ≥ ℵ₁`, Z. Balogh builds a topology on the set `2 ^ κ × ω₁` (here
`Pt κ = Col κ × Omega1`) by a recursion of length `2 ^ (2 ^ κ)`. This file gives the definitions;
the construction follows the paper (§1–2), with the bookkeeping filled in by us. Nothing here is
claimed as new.

* `Request κ`: a set of columns, or a pair of sets of points (a candidate binary cover).
  `req : Stage κ → Request κ` lists every set of columns exactly once and every pair at
  arbitrarily late stages (the specification is proved in `Balogh.Ctrl`).
* `CtrlData κ`, `CtrlData.Valid`: the control triples `(A, D, u)` of the paper, conditions
  (C1)–(C5), with `A = A0 × ω₁` and `u x = ∅` meaning that `x` is not in the domain of `u`.
  `ctrl : Col κ → CtrlData κ` lists every control triple at arbitrarily late columns (proved in
  `Balogh.Ctrl`).
* `side c : Pt κ → Bool`, defined by well-founded recursion on the column, and the pieces
  `piece c b = {x | side c x = b}`: the partition serving the binary cover `c` (Case 1 of the
  paper, Subcases 1.1–1.3). This partition depends only on the cover, not on the stage at which
  it is served, so it is defined outside the recursion on stages. The clopen shrinkings
  (`exists_isClopen_shrink`) are fixed once and for all (`shrinkIn`).
* `gdelta Y n`, `gset Y n = gdelta Y n × ω₁`: the decreasing sequence of Case 2, in closed form.
* `Served`: the stages of Case 1, by well-founded recursion on the stages: `ξ` is served iff the
  request at `ξ` is a binary cover of the points whose members are open in the topology `topBelow ξ`
  generated by `base0`, the pieces of the served stages below `ξ` and the sets `gset` of all
  set-of-columns stages below `ξ`, and no earlier served stage carries the same request. When
  these conditions fail at a cover stage, nothing is added at that stage.
* `baloghTop κ`, the topology generated by all of these, and the type synonym `BaloghX κ`
  carrying it.

The topology on `Omega1` is the scoped order topology of `Balogh.Omega1Top`.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, §1 (the construction) and §2.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set TopologicalSpace Topology
open scoped Cardinal

namespace TopologyByExample.Morita.Balogh

variable (κ : Cardinal.{0})

/-- The points: pairs of a column and a countable ordinal. -/
abbrev Pt : Type := Col κ × Omega1

/-- A pair of sets of points (a candidate binary cover, first member `c.1`, second `c.2`). -/
abbrev Cover : Type := Set (Pt κ) × Set (Pt κ)

/-- A request: a set of columns (`Sum.inl`) or a pair of sets of points (`Sum.inr`). -/
abbrev Request : Type := Set (Col κ) ⊕ Cover κ

/-- An item of a control function: a pair of sets of points, or a set of columns with an index. -/
abbrev Item : Type := Cover κ ⊕ (Set (Col κ) × ℕ)

variable {κ}

/-- The member of a pair with index `b` (`false ↦ c.1`, `true ↦ c.2`). -/
def coverPart (c : Cover κ) : Bool → Set (Pt κ)
  | false => c.1
  | true => c.2

/-- The union of whole columns over a set of columns. -/
def cyl (A0 : Set (Col κ)) : Set (Pt κ) := A0 ×ˢ univ

/-- The trace of a pair on the columns `A0`. -/
def traceCover (A0 : Set (Col κ)) (c : Cover κ) : Cover κ := (c.1 ∩ cyl A0, c.2 ∩ cyl A0)

/-- The restriction `S↾A` of a request to `A = A0 × ω₁`. -/
def reqTrace (A0 : Set (Col κ)) : Request κ → Request κ :=
  Sum.map (· ∩ A0) (traceCover A0)

/-- The kernel of an item: a pair is itself, a set of columns with an index is the set. -/
def Item.kernel : Item κ → Request κ
  | .inl c => .inr c
  | .inr p => .inl p.1

/-- `c` is a binary cover of `A`: both members lie in `A` and their union is `A`. -/
def IsCoverOf (A : Set (Pt κ)) (c : Cover κ) : Prop := c.1 ⊆ A ∧ c.2 ⊆ A ∧ c.1 ∪ c.2 = A

variable (κ) in
/-- The data of a control triple `(A, D, u)`, with `A = A0 × ω₁`. -/
structure CtrlData where
  /-- The columns of `A`. -/
  A0 : Set (Col κ)
  /-- The set `D` of binary covers of `A`. -/
  D : Set (Cover κ)
  /-- The function `u`; `u x = ∅` means that `x` is not in its domain. -/
  u : Pt κ → Set (Item κ)

namespace CtrlData

/-- The set `A = A0 × ω₁`. -/
def A (t : CtrlData κ) : Set (Pt κ) := cyl t.A0

/-- The kernels `u⁰(x)` of the items of `u x`. -/
def u0 (t : CtrlData κ) (x : Pt κ) : Set (Request κ) := Item.kernel '' t.u x

/-- Conditions (C1)–(C5) of a control triple. -/
structure Valid (t : CtrlData κ) : Prop where
  /-- (C1) `A0` has `κ` columns. -/
  card_A0 : #t.A0 = κ
  /-- (C2) `D` has at most `κ` members. -/
  card_D : #t.D ≤ κ
  /-- (C2) Each member of `D` is a binary cover of `A`. -/
  D_cover : ∀ c ∈ t.D, IsCoverOf t.A c
  /-- (C3) The domain of `u` lies in `A`. -/
  u_supp : ∀ x, x ∉ t.A → t.u x = ∅
  /-- (C4) Each `u x` is finite. -/
  u_finite : ∀ x, (t.u x).Finite
  /-- (C4) The pairs in each `u x` are binary covers of `A`. -/
  item_cover : ∀ x c, Sum.inl c ∈ t.u x → IsCoverOf t.A c
  /-- (C4) The sets of columns in each `u x` lie in `A0`. -/
  item_cols : ∀ x E n, Sum.inr (E, n) ∈ t.u x → E ⊆ t.A0
  /-- (C5) The kernels at different points are disjoint. -/
  u0_disjoint : ∀ x y, x ≠ y → Disjoint (t.u0 x) (t.u0 y)
  /-- (C5) The kernels are disjoint from `D`. -/
  u0_disjoint_D : ∀ x, Disjoint (t.u0 x) (Sum.inr '' t.D)

end CtrlData

instance : Nonempty (CtrlData κ) := ⟨⟨∅, ∅, fun _ ↦ ∅⟩⟩

variable (κ) in
/-- The list of control triples along the columns: every valid triple occurs at arbitrarily late
columns (`ctrl_recurrent`). -/
def ctrl : Col κ → CtrlData κ :=
  Classical.epsilon fun r : Col κ → CtrlData κ ↦
    ∀ (a : Col κ) (t : CtrlData κ), t.Valid → ∃ i, a < i ∧ r i = t

variable (κ) in
/-- The list of requests along the stages: every set of columns exactly once, every pair at
arbitrarily late stages (`req_inl_existsUnique`, `req_inr_frequently`). -/
def req : Stage κ → Request κ :=
  Classical.epsilon fun S : Stage κ → Request κ ↦
    (∀ Y : Set (Col κ), ∃! ξ, S ξ = .inl Y) ∧
      ∀ (c : Cover κ) (a : Stage κ), ∃ ξ, a < ξ ∧ S ξ = .inr c

/-! ## Shrinkings in a column -/

open Classical in
/-- A fixed clopen shrinking (`exists_isClopen_shrink`): when `Q` is clopen, `V₀`, `V₁` are open
and cover `Q`, a clopen `P ⊆ Q ∩ V₁` with `Q \ P ⊆ V₀`; otherwise the fallback `Q \ V₀`. -/
def shrinkIn (Q V₀ V₁ : Set Omega1) : Set Omega1 :=
  if h : IsClopen Q ∧ IsOpen V₀ ∧ IsOpen V₁ ∧ Q ⊆ V₀ ∪ V₁ then
    (exists_isClopen_shrink h.1 h.2.1 h.2.2.1 h.2.2.2).choose
  else Q \ V₀

theorem shrinkIn_subset {Q V₀ V₁ : Set Omega1} (hcov : Q ⊆ V₀ ∪ V₁) :
    shrinkIn Q V₀ V₁ ⊆ Q ∩ V₁ := by
  unfold shrinkIn
  split_ifs with h
  · exact (exists_isClopen_shrink h.1 h.2.1 h.2.2.1 h.2.2.2).choose_spec.2.1
  · exact fun x hx ↦ ⟨hx.1, (hcov hx.1).resolve_left hx.2⟩

theorem diff_shrinkIn_subset (Q V₀ V₁ : Set Omega1) : Q \ shrinkIn Q V₀ V₁ ⊆ V₀ := by
  unfold shrinkIn
  split_ifs with h
  · exact (exists_isClopen_shrink h.1 h.2.1 h.2.2.1 h.2.2.2).choose_spec.2.2
  · intro x hx
    by_contra h'
    exact hx.2 ⟨hx.1, h'⟩

theorem isClopen_shrinkIn {Q V₀ V₁ : Set Omega1} (hQ : IsClopen Q) (h₀ : IsOpen V₀)
    (h₁ : IsOpen V₁) (hcov : Q ⊆ V₀ ∪ V₁) : IsClopen (shrinkIn Q V₀ V₁) := by
  unfold shrinkIn
  split_ifs with h
  · exact (exists_isClopen_shrink h.1 h.2.1 h.2.2.1 h.2.2.2).choose_spec.1
  · exact absurd ⟨hQ, h₀, h₁, hcov⟩ h

/-! ## The partition serving a binary cover -/

/-- The section of a set of points at column `β`. -/
def sec (s : Set (Pt κ)) (β : Col κ) : Set Omega1 := {μ | (β, μ) ∈ s}

open Classical in
/-- The default side in column `β` (Subcases 1.1.b, 1.2.b, 1.3): a fixed clopen shrinking of the
traces of the two members on the column. -/
def dfltCol (c : Cover κ) (β : Col κ) (ν : Omega1) : Bool :=
  decide (ν ∈ shrinkIn univ (sec c.1 β) (sec c.2 β))

open Classical in
/-- The side in column `β` in Subcase 1.2.a, extending side `i` of the point at height `μ`:
the points of height `≤ μ` get side `i`, the rest a fixed clopen shrinking of `(μ, ω₁)`. -/
def extCol (c : Cover κ) (β : Col κ) (μ : Omega1) (i : Bool) (ν : Omega1) : Bool :=
  if ν ≤ μ then i else decide (ν ∈ shrinkIn (Ioi μ) (sec c.1 β) (sec c.2 β))

open Classical in
/-- One step of the column recursion defining the partition serving the cover `c`: the sides of
the points of column `β`, given the sides `rec` in the earlier columns. -/
def colStep (c : Cover κ) (β : Col κ) (rec : ∀ α, α < β → Omega1 → Bool) : Omega1 → Bool :=
  if traceCover (ctrl κ β).A0 c ∈ (ctrl κ β).D then
    -- Subcase 1.1
    if sec c.1 β = univ then fun _ ↦ false
    else if sec c.2 β = univ then fun _ ↦ true
    else dfltCol c β
  else if h : ∃ x, Sum.inl (traceCover (ctrl κ β).A0 c) ∈ (ctrl κ β).u x then
    -- Subcase 1.2
    if hα : h.choose.1 < β then
      if Iic h.choose.2 ⊆ sec (coverPart c (rec _ hα h.choose.2)) β then
        extCol c β h.choose.2 (rec _ hα h.choose.2)
      else dfltCol c β
    else dfltCol c β
  else dfltCol c β

/-- The side (`false`: first piece, `true`: second piece) of a point in the partition serving the
cover `c`, by well-founded recursion on the column. -/
def side (c : Cover κ) (x : Pt κ) : Bool :=
  wellFounded_lt.fix (C := fun _ ↦ Omega1 → Bool) (colStep c) x.1 x.2

theorem side_eq (c : Cover κ) (β : Col κ) (μ : Omega1) :
    side c (β, μ) = colStep c β (fun α _ ν ↦ side c (α, ν)) μ := by
  unfold side
  rw [WellFounded.fix_eq]

/-- The piece with index `b` of the partition serving `c`. -/
def piece (c : Cover κ) (b : Bool) : Set (Pt κ) := {x | side c x = b}

/-! ## The decreasing sequences of Case 2 -/

/-- The indices `m` with `(Y ∩ A0, m)` among the items of the control triple at column `β`. -/
def gIdx (Y : Set (Col κ)) (β : Col κ) : Set ℕ :=
  {m | ∃ x, Sum.inr (Y ∩ (ctrl κ β).A0, m) ∈ (ctrl κ β).u x}

/-- The columns of the `n`th set of Case 2 for the set of columns `Y`: the members of `Y`, and
the columns `β` (Subcase 2.1) for which some index `m ≥ n` occurs in `gIdx Y β`, provided these
indices are bounded (they are, for a valid control triple). -/
def gdelta (Y : Set (Col κ)) (n : ℕ) : Set (Col κ) :=
  {β | β ∈ Y ∨ (BddAbove (gIdx Y β) ∧ ∃ m ∈ gIdx Y β, n ≤ m)}

/-- The `n`th set `G^n = Y^n × ω₁` of Case 2. -/
def gset (Y : Set (Col κ)) (n : ℕ) : Set (Pt κ) := cyl (gdelta Y n)

/-! ## The subbase and the recursion on stages -/

/-- The row prefix `W μ = 2 ^ κ × μ`. -/
def Wset (μ : Omega1) : Set (Pt κ) := {x | x.2 < μ}

/-- The initial subbase: the row prefixes and the complements of points. -/
def base0 : Set (Set (Pt κ)) := range Wset ∪ range fun x : Pt κ ↦ ({x}ᶜ : Set (Pt κ))

/-- The two pieces of the partition serving `c`. -/
def coverPieces (c : Cover κ) : Set (Set (Pt κ)) := {piece c false, piece c true}

/-- The pieces for the request at stage `ξ` (empty if it is a set of columns). -/
def reqPieces (ξ : Stage κ) : Set (Set (Pt κ)) := Sum.elim (fun _ ↦ ∅) coverPieces (req κ ξ)

/-- The sets `gset Y n` for the request at stage `ξ` (empty if it is a pair). -/
def reqG (ξ : Stage κ) : Set (Set (Pt κ)) := Sum.elim (fun Y ↦ range (gset Y)) (fun _ ↦ ∅)
  (req κ ξ)

/-- The sets added at stage `η`, given the predicate `A` of served stages. -/
def stageSets (A : Stage κ → Prop) (η : Stage κ) : Set (Set (Pt κ)) :=
  {s | (A η ∧ s ∈ reqPieces η) ∨ s ∈ reqG η}

/-- The subbase generated by `base0` and the sets added at the stages in `s`. -/
def subbaseOf (A : Stage κ → Prop) (s : Set (Stage κ)) : Set (Set (Pt κ)) :=
  base0 ∪ ⋃ η ∈ s, stageSets A η

/-- One step of the recursion defining the served stages. -/
def servedStep (ξ : Stage κ) (IH : ∀ η, η < ξ → Prop) : Prop :=
  ∃ c : Cover κ, req κ ξ = .inr c ∧ c.1 ∪ c.2 = univ ∧
    (∀ b, IsOpen[generateFrom (base0 ∪ ⋃ η, ⋃ (h : η < ξ),
      {s | (IH η h ∧ s ∈ reqPieces η) ∨ s ∈ reqG η})] (coverPart c b)) ∧
    ∀ η (h : η < ξ), IH η h → req κ η ≠ req κ ξ

/-- The served stages `H₁` (Case 1). -/
def Served : Stage κ → Prop := wellFounded_lt.fix servedStep

/-- The topology generated before stage `ξ` (the `ξ`-open sets). -/
@[instance_reducible] def topBelow (ξ : Stage κ) : TopologicalSpace (Pt κ) :=
  generateFrom (subbaseOf Served (Iio ξ))

theorem served_iff (ξ : Stage κ) :
    Served ξ ↔ ∃ c : Cover κ, req κ ξ = .inr c ∧ c.1 ∪ c.2 = univ ∧
      (∀ b, IsOpen[topBelow ξ] (coverPart c b)) ∧ ∀ η < ξ, Served η → req κ η ≠ req κ ξ := by
  have hset : (base0 ∪ ⋃ η, ⋃ (_ : η < ξ),
      {s | (Served η ∧ s ∈ reqPieces η) ∨ s ∈ reqG η}) = subbaseOf Served (Iio ξ) := by
    ext s
    simp [subbaseOf, stageSets]
  have hb : topBelow ξ = generateFrom (base0 ∪ ⋃ η, ⋃ (_ : η < ξ),
      {s | (Served η ∧ s ∈ reqPieces η) ∨ s ∈ reqG η}) := by
    rw [topBelow, hset]
  rw [hb]
  exact Iff.of_eq (WellFounded.fix_eq wellFounded_lt servedStep ξ)

/-- The subbase `B` of Balogh's topology. -/
def subbase : Set (Set (Pt κ)) := subbaseOf Served univ

variable (κ) in
/-- Balogh's topology on `Pt κ`. -/
@[instance_reducible] def baloghTop : TopologicalSpace (Pt κ) := generateFrom subbase

variable (κ) in
/-- Balogh's space `X_κ`: the points `Pt κ` with Balogh's topology. -/
def BaloghX : Type := Pt κ

instance : TopologicalSpace (BaloghX κ) := baloghTop κ

theorem isOpen_baloghX_iff (U : Set (BaloghX κ)) :
    IsOpen U ↔ IsOpen[baloghTop κ] (U : Set (Pt κ)) := Iff.rfl

end TopologyByExample.Morita.Balogh

end
end
end _Consolidated_002

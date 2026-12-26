/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.StackCover
import Mathlib.Tactic

/-!
# Every partition of the constructed space contains the attached space

Suppose that no level of the long products is contained in a partition. Then each fibre `S` of a
piece is visited by one of the two sides at all high levels. The last piece shows that a point of
the base outside the exceptional sets is not visited by both sides. So the two sides induce a
splitting of the zero-dimensional space `Z` into two clopen sets. If each such splitting separates
the first point of an exceptional fibre from all other points of the fibre, this is a contradiction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved

open ClosedUnions

namespace Tails

variable {T K ι : Type} {D : ι → Type} {g : ∀ i, D i → K} [TopologicalSpace K]
  [∀ i, TopologicalSpace (D i)]

/-- If each level of a family of points meets one of two open sets, then some member of the family
has a neighbourhood which is contained in one of these sets at all high levels. -/
theorem exists_visit {Y : Type} {i : ι} {j : Y → D i} {τ : T → Bool × Set (D i)}
    (hτ : Function.Surjective τ) (hg : ∀ i, Continuous (g i)) {W : Bool → Set (Tails T g)}
    (hW : ∀ b, IsOpen (W b)) (h : ∀ a, ∃ y b, pt g a i (j y) ∈ W b) :
    ∃ y b, ∃ N ∈ 𝓝 (j y), ∃ β, ∀ a, β < a → ∀ d ∈ N, pt g a i d ∈ W b := by
  classical
  by_contra! hc
  let M : T → Set (Rank T) := fun t ↦ {a | (∃ y, (τ t).2 ∈ 𝓝 (j y)) →
    ∃ d ∈ (τ t).2, pt g a i d ∉ W (τ t).1}
  obtain ⟨a, ha⟩ := Rank.exists_common_limit M fun t β ↦ by
    by_cases hy : ∃ y, (τ t).2 ∈ 𝓝 (j y)
    · obtain ⟨y, hy⟩ := hy
      obtain ⟨a, hβ, d, hd, h1⟩ := hc y (τ t).1 _ hy β
      exact ⟨a, fun _ ↦ ⟨d, hd, h1⟩, hβ⟩
    · obtain ⟨a, ha⟩ := exists_gt β
      exact ⟨a, fun h ↦ (hy h).elim, ha⟩
  obtain ⟨y, b, hy⟩ := h a
  obtain ⟨J, hJ, N, hN, hJN⟩ := mem_nhds_prod_iff.1
    (((hW b).preimage (continuous_pt hg i)).mem_nhds (x := (a, j y)) hy)
  obtain ⟨t, ht⟩ := hτ (b, N)
  obtain ⟨a', ha', h1⟩ := mem_closure_iff_nhds.1 (ha t) J hJ
  have hM : (∃ y, (τ t).2 ∈ 𝓝 (j y)) → ∃ d ∈ (τ t).2, pt g a' i d ∉ W (τ t).1 := h1
  rw [ht] at hM
  obtain ⟨d, hd, h2⟩ := hM ⟨y, hN⟩
  exact h2 (hJN (show (a', d) ∈ J ×ˢ N from ⟨ha', hd⟩))

variable [∀ i, CompactSpace (D i)] [∀ i, T2Space (D i)]

/-- The points over a point of the base converge to it. -/
theorem eventually_pt {i : ι} {d : D i} {O : Set (Tails T g)} (hO : O ∈ 𝓝 (base g (g i d))) :
    ∃ β, ∀ a, β < a → pt g a i d ∈ O := by
  obtain ⟨U, hU, b, Φ, h⟩ := mem_nhds_base.1 hO
  exact ⟨b, fun a ha ↦ h _ (mem_of_mem_nhds hU) fun h1 ↦ (pt_mem_box.1 h1).1.not_gt ha⟩

theorem base_mem_of_tail {i : ι} {d : D i} {R : Set (Tails T g)} (hR : IsClosed R) {β : Rank T}
    (h : ∀ a, β < a → pt g a i d ∈ R) : base g (g i d) ∈ R := by
  by_contra hd
  obtain ⟨β', h'⟩ := eventually_pt (hR.isOpen_compl.mem_nhds hd)
  obtain ⟨a, ha⟩ := exists_gt (max β β')
  exact h' a ((le_max_right _ _).trans_lt ha) (h a ((le_max_left _ _).trans_lt ha))

end Tails

namespace Stack

open Tails

variable (A : Stack)

/-- Each splitting of `Z` which separates two given sets separates the first point of an exceptional
fibre from the other points of the fibre, and the exceptional points are nowhere dense. -/
structure Force (IA IB : Set A.Z) : Prop where
  thick : ∀ G : Set A.Z, IsOpen G → G.Nonempty → ∃ z ∈ G, (∀ e, A.π z ∉ A.om e) ∧
    ∀ s n, A.π z ∉ A.P s n true ∩ A.P s n false
  force : ∀ W : Set A.Z, IsClopen W → IA ⊆ W → Disjoint W IB → ∃ e, ∃ p ∈ A.om e,
    ((∀ z ∈ A.sec e none, A.π z = p → z ∈ W) ∧ ∀ c, ∀ z ∈ A.sec e (some c), A.π z = p → z ∉ W) ∨
    ((∀ z ∈ A.sec e none, A.π z = p → z ∉ W) ∧ ∀ c, ∀ z ∈ A.sec e (some c), A.π z = p → z ∈ W)

/-- The inclusion of the base. -/
noncomputable def bot (p : A.K) : A.Next := base _ (base A.gQ p)

theorem continuous_bot : Continuous A.bot := continuous_base.comp continuous_base

section Contra

variable {A} {R : Bool → Set A.Next}

/-- The point `p` is visited by the complement of `R (!b)`. -/
def Vis (R : Bool → Set A.Next) (b : Bool) (p : A.K) : Prop :=
  ∃ (i : A.Idx) (q : A.Fib i) (β : Rank A.T1), A.gQ i q = p ∧
    ∀ a, β < a → base _ (pt A.gQ a i q) ∉ R (!b)

variable (hR : ∀ b, IsClosed (R b)) (hRu : R true ∪ R false = univ)
  (hno : ∀ f : A.S → A.Next, Continuous f → Function.Injective f → ∃ y b, f y ∉ R (!b))

include hRu in
theorem mem_of_notMem {b : Bool} {x : A.Next} (h : x ∉ R (!b)) : x ∈ R b := by
  have h1 := hRu.ge (mem_univ x)
  cases b
  · exact h1.resolve_left h
  · exact h1.resolve_right h

include hR hRu hno in
/-- The points of `K1` near the images of a point of the zero-dimensional cover belong to one of the
closed sets. -/
theorem exists_side (κ : A.K0) : ∃ b, ∀ᶠ κ' in 𝓝 κ, base A.gX (A.cover κ') ∈ R b := by
  obtain ⟨y, b, N, hN, β, h⟩ := Tails.exists_visit (T := A.T2) (g := A.gX) (i := ()) (τ := id)
    (j := fun y : A.S ↦ (κ, y)) Function.surjective_id A.continuous_gX
    (W := fun b ↦ (R (!b))ᶜ) (fun b ↦ (hR _).isOpen_compl) fun a ↦ by
      refine hno _ ((continuous_pt A.continuous_gX ()).comp
        (f := fun y : A.S ↦ (a, (κ, y))) (by fun_prop)) fun y y' h ↦ ?_
      exact (Prod.ext_iff.1 (pt_injective' h).2).2
  refine ⟨b, ?_⟩
  have h1 : Continuous fun κ' : A.K0 ↦ (κ', y) := by fun_prop
  filter_upwards [h1.continuousAt.preimage_mem_nhds hN] with κ' hκ
  exact base_mem_of_tail (g := A.gX) (i := ()) (d := (κ', y)) (hR b) (β := β)
    fun a ha ↦ mem_of_notMem hRu (h a ha _ hκ)

include hR hRu hno in
/-- An ordinary point of the base is not visited by both sides. -/
theorem not_both {p : A.K} (h1 : ∀ e, p ∉ A.om e) (h2 : ∀ s n, p ∉ A.P s n true ∩ A.P s n false) :
    ¬(Vis R true p ∧ Vis R false p) := by
  rintro ⟨ht, hf⟩
  have hb : ∀ b, Vis R b p := fun b ↦ by cases b <;> assumption
  obtain ⟨x, rfl⟩ := A.surjective_pr p
  obtain ⟨b, h⟩ := exists_side hR hRu hno (base A.gZ x)
  obtain ⟨i, q, β, hq, hβ⟩ := hb (!b)
  obtain ⟨c, d, rfl⟩ := A.exists_up q
  have h3 : A.gZ (i, c) d = x := by
    have h4 : A.π (A.gZ (i, c) d).val.1 = A.π x.val.1 := hq
    refine Subtype.ext (Prod.ext (A.injOn_π _ _ h4 (h4 ▸ h1)) ?_)
    funext s n
    have h5 := (A.gZ (i, c) d).property s n
    rw [h4] at h5
    exact A.sign_unique (h2 s n) h5 (x.property s n)
  rw [← h3] at h
  obtain ⟨β', h'⟩ := eventually_pt h
  obtain ⟨a, ha⟩ := exists_gt (max β β')
  have h5 := h' a ((le_max_right _ _).trans_lt ha)
  have h6 := hβ a ((le_max_left _ _).trans_lt ha)
  rw [Bool.not_not] at h6
  exact h6 (by simpa using h5)

/-- If a neighbourhood of a point of a fibre is visited, the points of `Z` near the corresponding
point are mapped to visited points. -/
theorem eventually_vis {i : A.Idx} {c : A.ι} {x : A.Zs (A.side i)} (hx : x.val.1 ∈ A.win i c)
    (hs : ∀ n, A.π x.val.1 ∉ A.P (A.side i) n true ∩ A.P (A.side i) n false) {q : A.Fib i} {y : A.S}
    (hq : q.val = (A.cls i x, y)) (hy : y ∈ A.C c) {b : Bool} {N : Set (A.Fib i)} (hN : N ∈ 𝓝 q)
    {β : Rank A.T1} (h : ∀ a, β < a → ∀ q' ∈ N, base _ (pt A.gQ a i q') ∉ R (!b)) :
    ∀ᶠ z in 𝓝 x.val.1, Vis R b (A.π z) := by
  obtain ⟨N', hN', hNN⟩ := mem_nhds_subtype _ _ _ |>.1 hN
  rw [hq] at hN'
  have h1 : Continuous fun x' : A.Zs (A.side i) ↦ (A.cls i x', y) :=
    (A.continuous_cls i).prodMk continuous_const
  have h2 := h1.continuousAt.preimage_mem_nhds hN'
  obtain ⟨G, hG, hGo, hxG⟩ := mem_nhds_iff.1 h2
  have h3 : IsClosed ((fun x' : A.Zs (A.side i) ↦ x'.val.1) '' Gᶜ) :=
    (hGo.isClosed_compl.isCompact.image (by fun_prop)).isClosed
  have h4 : x.val.1 ∉ (fun x' : A.Zs (A.side i) ↦ x'.val.1) '' Gᶜ := by
    rintro ⟨x', hx', h5⟩
    refine hx' ?_
    have h6 : x' = x := by
      refine Subtype.ext (Prod.ext h5 (funext fun n ↦ ?_))
      refine A.sign_unique (hs n) ?_ (x.property n)
      have h7 := x'.property n
      rwa [show x'.val.1 = x.val.1 from h5] at h7
    rwa [h6]
  filter_upwards [h3.isOpen_compl.mem_nhds h4, (A.isClopen_win i c).2.mem_nhds hx] with z hz hzw
  choose ε hε using fun n ↦ A.mem_P (A.side i) n (A.π z)
  let x' : A.Zs (A.side i) := ⟨(z, ε), hε⟩
  have h5 : x' ∈ G := not_not.1 fun h ↦ hz ⟨x', h, rfl⟩
  exact ⟨i, ⟨(A.cls i x', y), c, ⟨x', hzw, rfl⟩, hy⟩, β, rfl, fun a ha ↦ h a ha _ (hNN (hG h5))⟩

include hR hno in
/-- Each complete fibre is visited. -/
theorem exists_vis {i : A.Idx} (j : A.S → A.Fib i) (hj : Continuous j) {n : A.N i}
    (hjn : ∀ y, (j y).val = (n, y)) : ∃ y b, ∃ N ∈ 𝓝 (j y), ∃ β, ∀ a, β < a → ∀ q ∈ N,
      base A.gX (pt A.gQ a i q) ∉ R (!b) := by
  refine Tails.exists_visit (T := A.T1) (g := A.gQ) (i := i) (j := j)
    (τ := fun t ↦ (t.1, Sigma.mk i ⁻¹' t.2)) (fun t ↦ ⟨(t.1, Sigma.mk i '' t.2), ?_⟩)
    A.continuous_gQ (W := fun b ↦ (base A.gX ⁻¹' R (!b))ᶜ)
    (fun b ↦ ((hR _).preimage continuous_base).isOpen_compl) fun a ↦ ?_
  · exact Prod.ext rfl (preimage_image_eq _ sigma_mk_injective)
  · refine hno (fun y ↦ base A.gX (pt A.gQ a i (j y))) (continuous_base.comp
      ((continuous_pt A.continuous_gQ i).comp (continuous_const.prodMk hj))) fun y y' h ↦ ?_
    have h1 := (pt_injective' (base_injective h)).2
    have h2 := (hjn y).symm.trans ((congrArg Subtype.val h1).trans (hjn y'))
    exact (Prod.ext_iff.1 h2).2

include hR hno in
/-- Near each point of `Z` all points are visited by the same side. -/
theorem exists_kind (z : A.Z) : ∃ b, ∀ᶠ z' in 𝓝 z, Vis R b (A.π z') := by
  obtain ⟨s, hs⟩ : ∃ s, ∀ n, A.π z ∉ A.P s n true ∩ A.P s n false := by
    by_contra! h
    obtain ⟨n, hn⟩ := h true
    obtain ⟨m, hm⟩ := h false
    exact (A.P_P n m).le_bot ⟨hn, hm⟩
  choose ε hε using fun n ↦ A.mem_P s n (A.π z)
  let x : A.Zs (A.side (.inl s)) := ⟨(z, ε), hε⟩
  let j : A.S → A.Fib (.inl s) := fun y ↦ ⟨(A.cls _ x, y),
    (mem_iUnion.1 (A.iUnion_C.ge (mem_univ y))).choose, ⟨x, mem_univ _, rfl⟩,
    (mem_iUnion.1 (A.iUnion_C.ge (mem_univ y))).choose_spec⟩
  obtain ⟨y, b, N, hN, β, h⟩ := exists_vis hR hno j
    (.subtype_mk (continuous_const.prodMk continuous_id) _) (fun _ ↦ rfl)
  obtain ⟨c, hc⟩ := mem_iUnion.1 (A.iUnion_C.ge (mem_univ y))
  exact ⟨b, eventually_vis (i := .inl s) (c := c) (x := x) (mem_univ _) hs rfl hc hN h⟩

include hR hRu hno in
theorem false_of_no_copy {IA IB : Set A.Z} (hF : A.Force IA IB)
    (hA : ∀ z ∈ IA, A.bot (A.π z) ∉ R false) (hB : ∀ z ∈ IB, A.bot (A.π z) ∉ R true) : False := by
  let V (b : Bool) : Set A.Z := {z | ∀ᶠ z' in 𝓝 z, Vis R b (A.π z')}
  have hVo (b) : IsOpen (V b) := isOpen_iff_mem_nhds.2 fun z hz ↦ eventually_eventually_nhds.2 hz
  have hV : (V true)ᶜ = V false := by
    ext z
    constructor
    · intro h
      obtain ⟨b, hb⟩ := exists_kind hR hno z
      cases b
      · exact hb
      · exact (h hb).elim
    · intro h h'
      obtain ⟨z', hz', h1, h2⟩ := hF.thick _ ((hVo true).inter (hVo false)) ⟨z, h', h⟩
      exact not_both hR hRu hno h1 h2 ⟨mem_of_mem_nhds hz'.1, mem_of_mem_nhds hz'.2⟩
  have hVc : IsClopen (V true) := ⟨by rw [← isOpen_compl_iff, hV]; exact hVo false, hVo true⟩
  have key {b : Bool} {z : A.Z} (hz : z ∈ V b) : A.bot (A.π z) ∈ R b := by
    obtain ⟨i, q, β, hq, h⟩ := mem_of_mem_nhds hz
    have h1 := base_mem_of_tail (g := A.gQ) (d := q) ((hR b).preimage (continuous_base (g := A.gX)))
      fun a ha ↦ mem_of_notMem hRu (h a ha)
    rwa [hq] at h1
  obtain ⟨e, p, hp, h⟩ := hF.force (V true) hVc
    (fun z hz ↦ not_not.1 fun h ↦ hA z hz (key (hV.le h)))
    (Set.disjoint_left.2 fun z hz hz' ↦ hB z hz' (key hz))
  choose z hz hzp using fun j ↦ A.exists_sec e p hp j
  have hsig (n) : p ∉ A.P true n true ∩ A.P true n false := A.gl_P (.inr e) hp true n
  choose ε hε using fun n ↦ A.mem_P true n p
  let x (j : Option A.ι) : A.Zs (A.side (.inr e)) := ⟨(z j, ε), fun n ↦ by
    change A.π (z j) ∈ _
    rw [hzp j]
    exact hε n⟩
  have hcls (j) : A.cls (.inr e) (x j) = A.cls (.inr e) (x none) :=
    A.cls_eq.2 (.inr ⟨(hzp j).trans (hzp none).symm, by
      change A.π (z j) ∈ A.om e
      rw [hzp j]
      exact hp⟩)
  let j : A.S → A.Fib (.inr e) := fun y ↦ ⟨(A.cls _ (x none), y),
    (mem_iUnion.1 (A.iUnion_C.ge (mem_univ y))).choose, ⟨x none, .inl (hz none), rfl⟩,
    (mem_iUnion.1 (A.iUnion_C.ge (mem_univ y))).choose_spec⟩
  obtain ⟨y, b, N, hN, β, h1⟩ := exists_vis hR hno j
    (.subtype_mk (continuous_const.prodMk continuous_id) _) (fun _ ↦ rfl)
  obtain ⟨c, hc⟩ := mem_iUnion.1 (A.iUnion_C.ge (mem_univ y))
  have hmem (k : Option A.ι) (hk : z k ∈ A.win (.inr e) c) : z k ∈ V b := by
    refine eventually_vis (i := .inr e) (c := c) (x := x k) hk (fun n ↦ ?_)
      (Prod.ext (hcls k).symm rfl) hc hN h1
    change A.π (z k) ∉ _
    rw [hzp k]
    exact hsig n
  have h2 := hmem none (.inl (hz none))
  have h3 := hmem (some c) (.inr (hz (some c)))
  rcases h with ⟨h4, h5⟩ | ⟨h4, h5⟩
  · have h6 := h4 _ (hz none) (hzp none)
    have h7 := h5 c _ (hz _) (hzp _)
    cases b
    · exact hV.ge h2 h6
    · exact h7 h3
  · have h6 := h4 _ (hz none) (hzp none)
    have h7 := h5 c _ (hz _) (hzp _)
    cases b
    · exact hV.ge h3 h7
    · exact h6 h2

end Contra

/-- The constructed space has larger large inductive dimension than the attached space. -/
theorem not_cut_next {IA IB : Set A.Z} (hF : A.Force IA IB) (hA : IsClosed IA) (hB : IsClosed IB)
    (hAB : Disjoint (A.π '' IA) (A.π '' IB)) {k : ℕ} (hS : ¬Cut k (univ : Set A.S)) :
    ¬Cut (k + 1) (univ : Set A.Next) := by
  intro h
  have hinj : Function.Injective A.bot := base_injective.comp base_injective
  have hcl {I : Set A.Z} (hI : IsClosed I) : IsClosed (A.bot '' (A.π '' I)) :=
    ((hI.isCompact.image A.continuous_π).image A.continuous_bot).isClosed
  obtain ⟨P, Q, hP, hQ, hPQ, h1, h2, h3⟩ := h _ _ (hcl hA) (hcl hB)
    ((disjoint_image_iff hinj).2 hAB)
  by_contra
  refine false_of_no_copy (R := fun b ↦ cond b P Q) (fun b ↦ by cases b <;> assumption)
    (univ_subset_iff.1 hPQ) (fun f hf hfi ↦ ?_) hF
    (fun z hz hz' ↦ h2.le_bot ⟨hz', _, ⟨z, hz, rfl⟩, rfl⟩)
    fun z hz hz' ↦ h1.le_bot ⟨hz', _, ⟨z, hz, rfl⟩, rfl⟩
  by_contra! h4
  refine hS (Splits.cut_preimage (hf.isClosedEmbedding hfi) (h3.mono ?_))
  rintro _ ⟨y, -, rfl⟩
  exact ⟨mem_univ _, h4 y false, h4 y true⟩

end Stack

end TopologyByExample.OpenProblems.Resolved

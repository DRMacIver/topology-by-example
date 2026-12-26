/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.BardylaOsipov.Basic

/-!
# A space of finite lists in which every list is joined to the empty list

Let `X` be a `T₁` space with two distinguished points `a ≠ b`, and let `X°` be the set of the
other points. On the type `HSpace a b` of finite lists of points of `X°` we put the final
topology of the maps `phi a b w : X → HSpace a b` (one for each list `w`), which send `a` to `w`,
`b` to the empty list and any other point `x` to `x :: w`. So every list is joined to the empty
list by a continuous image of `X`, and:

* `apply_eq_apply_nil`: if every continuous map from `X` to a space `R` takes the same value at
  `a` and at `b`, then every continuous map from `HSpace a b` to `R` is constant;
* `T1Space (HSpace a b)` when `X` is `T₁`, and `nontrivial` when `X°` is nonempty;
* `totallyCountablyNormal` and `regularSpace`: if moreover `X` is regular and `ω`-bounded (the
  closure of every countable set is compact), then `HSpace a b` is totally countably normal, and
  in particular regular.

The same argument gives total κ-normality for any infinite κ when `X` is κ-bounded.
This construction plays the role of the iterated construction (after H. Herrlich) in
S. Bardyla and A. Osipov, *On regular κ-bounded spaces admitting only constant continuous
mappings into T₁ spaces of pseudo-character ≤ κ* (arXiv:1912.10423, preprint). The one-step list
construction and the proofs here (the closed set built from suffixes, which shows that every
closed set inside the closure of a countable set has compact preimages, and the recursive choice
of the separating open sets along lists) are the agents' own and are not claimed as new. A
different space of lists, with neighbourhoods making it a Moore space, is used for TBE-OP-4200
(`TopologyByExample.BrandenburgMysior`).

The original proof was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman). The generalization to arbitrary infinite cardinals was written
by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped Cardinal

namespace TopologyByExample.BardylaOsipov

variable {X : Type*} (a b : X)

/-- The points of `X` other than `a` and `b`. -/
abbrev Pt : Type _ := {x : X // x ≠ a ∧ x ≠ b}

/-- The carrier of the list space: finite lists of points of `X` other than `a`, `b`. It is a
type synonym, so as not to inherit the topology of `List`. -/
def HSpace : Type _ := List (Pt a b)

open Classical in
/-- The map joining the list `w` to the empty list: `a ↦ w`, `b ↦ []`, `x ↦ x :: w`. -/
noncomputable def phi (w : HSpace a b) (x : X) : HSpace a b :=
  if hxa : x = a then w
  else if hxb : x = b then ([] : List (Pt a b))
  else ((⟨x, hxa, hxb⟩ : Pt a b) :: (w : List (Pt a b)) : List (Pt a b))

/-- `phi a b w` sends `a` to `w`. -/
theorem phi_a (w : HSpace a b) : phi a b w a = w := by simp only [phi, ↓reduceDIte]

/-- `phi a b w` sends `b` to the empty list. -/
theorem phi_b (hab : a ≠ b) (w : HSpace a b) : phi a b w b = ([] : List (Pt a b)) := by
  simp [phi, hab.symm]; rfl

/-- `phi a b w` sends a point `x ≠ a, b` to `x :: w`. -/
theorem phi_val (w : HSpace a b) (p : Pt a b) :
    phi a b w p.val = (p :: (w : List (Pt a b)) : List (Pt a b)) := by
  simp [phi, p.property.1, p.property.2]; rfl

/-- Membership of `phi a b w x` in a set of lists, by cases on `x`. -/
theorem phi_mem_iff (hab : a ≠ b) {s : Set (HSpace a b)} {w : HSpace a b} {x : X} :
    phi a b w x ∈ s ↔ (x = a ∧ w ∈ s) ∨ (x = b ∧ ([] : List (Pt a b)) ∈ s) ∨
      ∃ h : x ≠ a ∧ x ≠ b, ((⟨x, h⟩ : Pt a b) :: (w : List (Pt a b)) : HSpace a b) ∈ s := by
  rcases eq_or_ne x a with rfl | hxa
  · simp only [phi_a, true_and, hab, false_and, ne_eq, not_true_eq_false, not_false_eq_true,
      and_true, IsEmpty.exists_iff, or_self, or_false]
  rcases eq_or_ne x b with hxb | hxb
  · rw [hxb, phi_b a b hab]
    constructor
    · exact fun h => Or.inr (Or.inl ⟨rfl, h⟩)
    · rintro (⟨h, -⟩ | ⟨-, h⟩ | ⟨h, -⟩)
      exacts [absurd (hxb.trans h) hxa, h, absurd rfl h.2]
  rw [show x = (⟨x, hxa, hxb⟩ : Pt a b).val from rfl, phi_val]
  constructor
  · exact fun h => Or.inr (Or.inr ⟨⟨hxa, hxb⟩, h⟩)
  · rintro (⟨h, -⟩ | ⟨h, -⟩ | ⟨_, h⟩)
    exacts [absurd h hxa, absurd h hxb, h]

/-- The list space is nontrivial as soon as `X` has a point other than `a` and `b`. -/
theorem nontrivial (c : X) (hca : c ≠ a) (hcb : c ≠ b) : Nontrivial (HSpace a b) :=
  ⟨⟨([] : List (Pt a b)), ([⟨c, hca, hcb⟩] : List (Pt a b)), (List.cons_ne_nil _ _).symm⟩⟩

/-- A finite set of the form `{x | x = y ∧ P}`. -/
theorem finite_eq_and (y : X) (P : Prop) : {x : X | x = y ∧ P}.Finite :=
  (finite_singleton y).subset fun _ hx => hx.1

variable [TopologicalSpace X]

/-- The final topology of the maps `phi a b w`. -/
noncomputable instance : TopologicalSpace (HSpace a b) :=
  ⨆ w, TopologicalSpace.coinduced (phi a b w) ‹_›

/-- A set of lists is open iff its preimage under every `phi a b w` is open. -/
theorem isOpen_iff {s : Set (HSpace a b)} : IsOpen s ↔ ∀ w, IsOpen (phi a b w ⁻¹' s) :=
  isOpen_iSup_iff.trans (forall_congr' fun _ => isOpen_coinduced)

/-- A set of lists is closed iff its preimage under every `phi a b w` is closed. -/
theorem isClosed_iff {s : Set (HSpace a b)} : IsClosed s ↔ ∀ w, IsClosed (phi a b w ⁻¹' s) :=
  isClosed_iSup_iff.trans (forall_congr' fun _ => isClosed_coinduced)

/-- Each map `phi a b w` is continuous. -/
theorem continuous_phi (w : HSpace a b) : Continuous (phi a b w) :=
  continuous_iff_coinduced_le.2 (le_iSup (fun w => TopologicalSpace.coinduced (phi a b w) _) w)


omit [TopologicalSpace X] in
/-- Membership of `phi a b w p` for a point `p ≠ a, b`. -/
theorem phi_val_mem (w : HSpace a b) (p : Pt a b) {s : Set (HSpace a b)} :
    phi a b w p.val ∈ s ↔ ((p :: (w : List (Pt a b)) : List (Pt a b)) : HSpace a b) ∈ s := by
  rw [phi_val]
  exact Iff.rfl

/-- If every continuous map from `X` to `R` identifies `a` and `b`, then every continuous map
from the list space to `R` is constant: its value at `w` equals its value at `[]`. -/
theorem apply_eq_apply_nil {R : Type*} [TopologicalSpace R] (hab : a ≠ b)
    (hX : ∀ g : X → R, Continuous g → g a = g b) (f : HSpace a b → R) (hf : Continuous f)
    (w : HSpace a b) : f w = f ([] : List (Pt a b)) := by
  have h := hX (f ∘ phi a b w) (hf.comp (continuous_phi a b w))
  simp only [Function.comp_apply, phi_a, phi_b a b hab] at h
  exact h

/-- The list space of a `T₁` space is `T₁`. -/
instance [T1Space X] : T1Space (HSpace a b) := by
  refine ⟨fun v => (isClosed_iff a b).2 fun w => ?_⟩
  refine Set.Finite.isClosed (Set.Finite.subset
    (((({a, b} : Set X)).toFinite).union ((List.finite_toSet (v : List (Pt a b))).image
      Subtype.val)) ?_)
  intro x hx
  by_cases hxa : x = a
  · exact Or.inl (Or.inl hxa)
  by_cases hxb : x = b
  · exact Or.inl (Or.inr hxb)
  refine Or.inr ⟨⟨x, hxa, hxb⟩, ?_, rfl⟩
  have h : phi a b w (⟨x, hxa, hxb⟩ : Pt a b).val = _ := phi_val a b w ⟨x, hxa, hxb⟩
  simp only [mem_preimage, mem_singleton_iff] at hx
  rw [hx] at h
  rw [h]
  exact List.mem_cons_self


/-! ### Closed sets inside the closure of a countable set have compact preimages -/

namespace ListSpace

variable {a b}

/-- The suffixes of the members of a set of lists. -/
def suffixes (C : Set (HSpace a b)) : Set (HSpace a b) :=
  {v | ∃ c ∈ C, List.IsSuffix (v : List (Pt a b)) (c : List (Pt a b))}

omit [TopologicalSpace X] in
/-- The suffixes of a countable set of lists form a countable set. -/
theorem countable_suffixes {C : Set (HSpace a b)} (hC : C.Countable) :
    (suffixes C).Countable := by
  have : suffixes C = ⋃ c ∈ C, {v : HSpace a b | (v : List (Pt a b)) ∈ List.tails c} := by
    ext v
    simp only [suffixes, mem_iUnion, mem_ofPred_eq, exists_prop]
    exact exists_congr fun c => and_congr_right fun _ => (List.mem_tails _ _).symm
  rw [this]
  exact hC.biUnion fun c _ => (List.finite_toSet _).countable

omit [TopologicalSpace X] in
/-- Each list is one of its own suffixes. -/
theorem subset_suffixes (C : Set (HSpace a b)) : C ⊆ suffixes C :=
  fun c hc => ⟨c, hc, List.suffix_refl _⟩

omit [TopologicalSpace X] in
/-- The tail of a member of `suffixes C` is again a member. -/
theorem suffixes_of_cons {C : Set (HSpace a b)} {p : Pt a b} {u : HSpace a b}
    (h : ((p :: (u : List (Pt a b)) : List (Pt a b)) : HSpace a b) ∈ suffixes C) :
    u ∈ suffixes C :=
  let ⟨c, hc, hs⟩ := h
  ⟨c, hc, (List.suffix_cons p _).trans hs⟩

/-- The points `x` of `X` such that `x :: w` lies in `T`. -/
def heads (T : Set (HSpace a b)) (w : HSpace a b) : Set X :=
  Subtype.val '' {p : Pt a b | ((p :: (w : List (Pt a b)) : List (Pt a b)) : HSpace a b) ∈ T}

omit [TopologicalSpace X] in
/-- `heads T w` is countable when `T` is. -/
theorem countable_heads {T : Set (HSpace a b)} (hT : T.Countable) (w : HSpace a b) :
    (heads T w).Countable := by
  refine (hT.preimage (f := fun p : Pt a b =>
    ((p :: (w : List (Pt a b)) : List (Pt a b)) : HSpace a b)) ?_).image _
  intro p q h
  exact List.head_eq_of_cons_eq h

/-- The membership predicate of the closed hull `hull T` (see there). -/
def HullMem (T : Set (HSpace a b)) : List (Pt a b) → Prop
  | [] => True
  | p :: u => ((p :: u : List (Pt a b)) : HSpace a b) ∈ T ∨
      ((u : HSpace a b) ∈ T ∧ p.val ∈ closure (heads T u))

/-- The set `{[]} ∪ T ∪ {x :: u | u ∈ T, x ∈ closure (heads T u)}`; closed when `T` is closed
under taking tails. -/
def hull (T : Set (HSpace a b)) : Set (HSpace a b) := {v | HullMem T v}

/-- `T` is contained in its hull. -/
theorem subset_hull (T : Set (HSpace a b)) : T ⊆ hull T := by
  intro v hv
  change HullMem T v
  match v, hv with
  | [], _ => trivial
  | _ :: _, hv => exact Or.inl hv

/-- The empty list lies in every hull. -/
theorem nil_mem_hull (T : Set (HSpace a b)) : (([] : List (Pt a b)) : HSpace a b) ∈ hull T :=
  trivial

/-- The preimage of the hull under `phi a b w` is bounded by the heads and the two ends. -/
theorem preimage_hull_subset (hab : a ≠ b) (T : Set (HSpace a b)) (w : HSpace a b) :
    phi a b w ⁻¹' hull T ⊆ closure (heads T w ∪ {a, b}) := by
  intro x hx
  rcases (phi_mem_iff a b hab).1 (mem_preimage.1 hx) with ⟨rfl, -⟩ | ⟨rfl, -⟩ | ⟨h, hm⟩
  · exact subset_closure (Or.inr (Or.inl rfl))
  · exact subset_closure (Or.inr (Or.inr rfl))
  · rcases hm with hm | ⟨-, hm⟩
    · exact subset_closure (Or.inl ⟨⟨x, h⟩, hm, rfl⟩)
    · exact closure_mono subset_union_left hm

/-- The hull of a set closed under taking tails is closed. -/
theorem isClosed_hull [T1Space X] (hab : a ≠ b) {T : Set (HSpace a b)}
    (hT : ∀ (p : Pt a b) (u : HSpace a b),
      ((p :: (u : List (Pt a b)) : List (Pt a b)) : HSpace a b) ∈ T → u ∈ T) :
    IsClosed (hull T) := by
  refine (isClosed_iff a b).2 fun w => ?_
  by_cases hw : w ∈ T
  · convert (isClosed_closure : IsClosed (closure (heads T w ∪ {a, b}))) using 1
    refine (preimage_hull_subset hab T w).antisymm ?_
    rw [closure_union, (Set.toFinite ({a, b} : Set X)).isClosed.closure_eq]
    intro x hx
    rw [mem_preimage, phi_mem_iff a b hab]
    by_cases hxa : x = a
    · exact Or.inl ⟨hxa, subset_hull T hw⟩
    by_cases hxb : x = b
    · exact Or.inr (Or.inl ⟨hxb, nil_mem_hull T⟩)
    refine Or.inr (Or.inr ⟨⟨hxa, hxb⟩, Or.inr ⟨hw, ?_⟩⟩)
    rcases hx with hx | hx | hx
    exacts [hx, absurd hx hxa, absurd hx hxb]
  · refine ((Set.toFinite ({a, b} : Set X)).subset ?_).isClosed
    intro x hx
    rcases (phi_mem_iff a b hab).1 (mem_preimage.1 hx) with ⟨hxa, -⟩ | ⟨hxb, -⟩ | ⟨h, hm⟩
    · exact Or.inl hxa
    · exact Or.inr hxb
    · rcases hm with hm | ⟨hm, -⟩
      exacts [absurd (hT _ _ hm) hw, absurd hm hw]

end ListSpace

open ListSpace in
/-- If `X` is `T₁` and `ω`-bounded, every closed set of lists lying in the closure of a countable
set has compact preimages under the maps `phi a b u`. -/
theorem isCompact_preimage_phi [T1Space X] (hX : OmegaBounded X)
    (hab : a ≠ b) {C : Set (HSpace a b)} (hC : C.Countable) {F : Set (HSpace a b)}
    (hF : IsClosed F) (hFC : F ⊆ closure C) (u : HSpace a b) :
    IsCompact (phi a b u ⁻¹' F) := by
  have hE : IsClosed (hull (suffixes C)) :=
    isClosed_hull hab fun p v hv => suffixes_of_cons hv
  have hCE : closure C ⊆ hull (suffixes C) :=
    closure_minimal ((subset_suffixes C).trans (subset_hull _)) hE
  have hK : IsCompact (closure (heads (suffixes C) u ∪ {a, b})) :=
    hX _ ((countable_heads (countable_suffixes hC) u).union (Set.toFinite _).countable)
  exact hK.of_isClosed_subset (hF.preimage (continuous_phi a b u))
    ((preimage_mono (hFC.trans hCE)).trans (preimage_hull_subset hab _ u))


/-! ### Total countable normality -/

namespace ListSpace

variable {a b} (F U : Set (HSpace a b))

/-- The compact set to be enclosed at the list `u` (with `pa` saying whether `a` must be). -/
noncomputable def Kset (pa : Prop) (u : HSpace a b) : Set X :=
  phi a b u ⁻¹' F ∪ {x | x = a ∧ pa} ∪ {x | x = b ∧ (([] : List (Pt a b)) : HSpace a b) ∈ F}

/-- The open set within which the closure must stay at the list `u` (with `pc` saying whether
`a` may lie in it). -/
noncomputable def Gset (pc : Prop) (u : HSpace a b) : Set X :=
  (phi a b u ⁻¹' U \ {x | x = a ∧ ¬pc}) \
    {x | x = b ∧ (([] : List (Pt a b)) : HSpace a b) ∉ F}

open Classical in
/-- An open set containing `Kset F pa u` whose closure lies in `Gset F U pc u`, if any. -/
noncomputable def pick (pa pc : Prop) (u : HSpace a b) : Set X :=
  if h : ∃ V : Set X, IsOpen V ∧ Kset F pa u ⊆ V ∧ closure V ⊆ Gset F U pc u then h.choose
  else ∅

/-- `pick` has the required properties whenever some set does. -/
theorem pick_spec {pa pc : Prop} {u : HSpace a b}
    (h : ∃ V : Set X, IsOpen V ∧ Kset F pa u ⊆ V ∧ closure V ⊆ Gset F U pc u) :
    IsOpen (pick F U pa pc u) ∧ Kset F pa u ⊆ pick F U pa pc u ∧
      closure (pick F U pa pc u) ⊆ Gset F U pc u := by
  unfold pick
  split_ifs
  exact h.choose_spec

/-- The open sets `O u ⊆ X`, chosen by recursion on the list `u`. -/
noncomputable def O : List (Pt a b) → Set X
  | [] => pick F U ((([] : List (Pt a b)) : HSpace a b) ∈ F)
      ((([] : List (Pt a b)) : HSpace a b) ∈ F) ([] : List (Pt a b))
  | p :: u => pick F U (p.val ∈ O u) (p.val ∈ closure (O u)) (p :: u : List (Pt a b))

/-- Membership in the open set `V` being built. -/
def InV : List (Pt a b) → Prop
  | [] => (([] : List (Pt a b)) : HSpace a b) ∈ F
  | p :: u => p.val ∈ O F U u

/-- Membership in the closed set `C'` being built. -/
def InC : List (Pt a b) → Prop
  | [] => (([] : List (Pt a b)) : HSpace a b) ∈ F
  | p :: u => p.val ∈ closure (O F U u)

/-- The defining equation of `O` in terms of `InV` and `InC`. -/
theorem O_eq (u : List (Pt a b)) : O F U u = pick F U (InV F U u) (InC F U u) u := by
  cases u <;> rfl

variable {F U}

/-- The induction step: under the three invariants at `u`, a separating open set exists. -/
theorem exists_of_hyp [T1Space X] [RegularSpace X] (hab : a ≠ b)
    (hc : ∀ u, IsCompact (phi a b u ⁻¹' F))
    (hU : IsOpen U) (hFU : F ⊆ U) (u : HSpace a b) (h1 : u ∈ F → InV F U u)
    (h2 : InV F U u → InC F U u) (h3 : InC F U u → u ∈ U) :
    ∃ V : Set X, IsOpen V ∧ Kset F (InV F U u) u ⊆ V ∧ closure V ⊆ Gset F U (InC F U u) u := by
  have hK : IsCompact (Kset F (InV F U u) u) :=
    ((hc u).union
      (finite_eq_and a _).isCompact).union (finite_eq_and b _).isCompact
  have hG : IsOpen (Gset F U (InC F U u) u) :=
    ((hU.preimage (continuous_phi a b u)).sdiff (finite_eq_and a _).isClosed).sdiff
      (finite_eq_and b _).isClosed
  refine hK.exists_isOpen_closure_subset (hG.mem_nhdsSet.2 ?_)
  rintro x ((hx | ⟨rfl, hv⟩) | ⟨rfl, he⟩)
  · refine ⟨⟨hFU hx, ?_⟩, ?_⟩
    · rintro ⟨rfl, hc⟩
      rw [mem_preimage, phi_a] at hx
      exact hc (h2 (h1 hx))
    · rintro ⟨rfl, hne⟩
      rw [mem_preimage, phi_b _ _ hab] at hx
      exact hne hx
  · refine ⟨⟨?_, fun h => h.2 (h2 hv)⟩, fun h => hab h.1⟩
    rw [mem_preimage, phi_a]
    exact h3 (h2 hv)
  · refine ⟨⟨?_, fun h => hab h.1.symm⟩, fun h => h.2 he⟩
    rw [mem_preimage, phi_b _ _ hab]
    exact hFU he

/-- The three invariants `u ∈ F → InV u`, `InV u → InC u`, `InC u → u ∈ U`, by induction on
`u`. -/
theorem hyp [T1Space X] [RegularSpace X] (hab : a ≠ b)
    (hc : ∀ u, IsCompact (phi a b u ⁻¹' F))
    (hU : IsOpen U) (hFU : F ⊆ U) (u : List (Pt a b)) :
    ((u : HSpace a b) ∈ F → InV F U u) ∧ (InV F U u → InC F U u) ∧
      (InC F U u → (u : HSpace a b) ∈ U) := by
  induction u with
  | nil => exact ⟨id, id, fun h => hFU h⟩
  | cons p u ih =>
    have spec := pick_spec F U (exists_of_hyp hab hc hU hFU u ih.1 ih.2.1 ih.2.2)
    rw [← O_eq] at spec
    refine ⟨fun h => spec.2.1 (Or.inl (Or.inl ?_)), fun h => subset_closure h, fun h => ?_⟩
    · exact (phi_val_mem a b u p).2 h
    · exact (phi_val_mem a b u p).1 (spec.2.2 h).1.1

/-- `O u` is open, contains `Kset`, and its closure lies in `Gset`. -/
theorem spec_O [T1Space X] [RegularSpace X] (hab : a ≠ b)
    (hc : ∀ u, IsCompact (phi a b u ⁻¹' F))
    (hU : IsOpen U) (hFU : F ⊆ U) (u : List (Pt a b)) :
    IsOpen (O F U u) ∧ Kset F (InV F U u) u ⊆ O F U u ∧
      closure (O F U u) ⊆ Gset F U (InC F U u) u := by
  have h := hyp hab hc hU hFU u
  rw [O_eq]
  exact pick_spec F U (exists_of_hyp hab hc hU hFU u h.1 h.2.1 h.2.2)

end ListSpace

open ListSpace in
/-- A set with compact inverse image on every copy can be separated from
a disjoint closed set. -/
theorem separate_of_compact_preimages [T1Space X] [RegularSpace X] (hab : a ≠ b)
    {F U : Set (HSpace a b)} (hc : ∀ u, IsCompact (phi a b u ⁻¹' F))
    (hU : IsOpen U) (hFU : F ⊆ U) :
    ∃ V : Set (HSpace a b), IsOpen V ∧ F ⊆ V ∧ closure V ⊆ U := by
  have spec := spec_O hab hc hU hFU
  have hyp' := hyp hab hc hU hFU
  have hV : IsOpen {u : HSpace a b | InV F U u} := by
    refine (isOpen_iff a b).2 fun w => ?_
    have : phi a b w ⁻¹' {u : HSpace a b | InV F U u} =
        O F U w \ ({x | x = a ∧ ¬InV F U w} ∪
          {x | x = b ∧ ¬(([] : List (Pt a b)) : HSpace a b) ∈ F}) := by
      ext x
      rw [mem_preimage, phi_mem_iff a b hab]
      constructor
      · rintro (⟨rfl, hv⟩ | ⟨rfl, he⟩ | ⟨h, hv⟩)
        · refine ⟨(spec w).2.1 (Or.inl (Or.inr ⟨rfl, hv⟩)), ?_⟩
          rintro (⟨-, hn⟩ | ⟨h, -⟩)
          exacts [hn hv, hab h]
        · refine ⟨(spec w).2.1 (Or.inr ⟨rfl, he⟩), ?_⟩
          rintro (⟨h, -⟩ | ⟨-, hn⟩)
          exacts [hab h.symm, hn he]
        · refine ⟨hv, ?_⟩
          rintro (⟨hxa, -⟩ | ⟨hxb, -⟩)
          exacts [h.1 hxa, h.2 hxb]
      · rintro ⟨hx, hn⟩
        by_cases hxa : x = a
        · exact Or.inl ⟨hxa, by_contra fun h => hn (Or.inl ⟨hxa, h⟩)⟩
        by_cases hxb : x = b
        · exact Or.inr (Or.inl ⟨hxb, by_contra fun h => hn (Or.inr ⟨hxb, h⟩)⟩)
        exact Or.inr (Or.inr ⟨⟨hxa, hxb⟩, hx⟩)
    rw [this]
    exact (spec w).1.sdiff ((finite_eq_and a _).union (finite_eq_and b _)).isClosed
  have hC' : IsClosed {u : HSpace a b | InC F U u} := by
    refine (isClosed_iff a b).2 fun w => ?_
    have : phi a b w ⁻¹' {u : HSpace a b | InC F U u} =
        closure (O F U w) ∪ {x | x = a ∧ InC F U w} ∪
          {x | x = b ∧ (([] : List (Pt a b)) : HSpace a b) ∈ F} := by
      ext x
      rw [mem_preimage, phi_mem_iff a b hab]
      constructor
      · rintro (⟨rfl, hc⟩ | ⟨rfl, he⟩ | ⟨_, hc⟩)
        exacts [Or.inl (Or.inr ⟨rfl, hc⟩), Or.inr ⟨rfl, he⟩, Or.inl (Or.inl hc)]
      · rintro ((hx | ⟨rfl, hc⟩) | ⟨rfl, he⟩)
        · have hG := (spec w).2.2 hx
          by_cases hxa : x = a
          · exact Or.inl ⟨hxa, by_contra fun h => hG.1.2 ⟨hxa, h⟩⟩
          by_cases hxb : x = b
          · exact Or.inr (Or.inl ⟨hxb, by_contra fun h => hG.2 ⟨hxb, h⟩⟩)
          exact Or.inr (Or.inr ⟨⟨hxa, hxb⟩, hx⟩)
        · exact Or.inl ⟨rfl, hc⟩
        · exact Or.inr (Or.inl ⟨rfl, he⟩)
    rw [this]
    exact (isClosed_closure.union (finite_eq_and a _).isClosed).union
      (finite_eq_and b _).isClosed
  refine ⟨{u : HSpace a b | InV F U u}, hV, fun (u : HSpace a b) hu => (hyp' u).1 hu, ?_⟩
  exact (closure_minimal (fun (u : HSpace a b) hu => (hyp' u).2.1 hu) hC').trans
    fun (u : HSpace a b) hu => (hyp' u).2.2 hu

/-- If `X` is regular, T₁ and ω-bounded, the list space is totally countably normal. -/
theorem totallyCountablyNormal [T1Space X] [RegularSpace X] (hX : OmegaBounded X)
    (hab : a ≠ b) : TotallyCountablyNormal (HSpace a b) :=
  fun _ hC _ hF hFC _ hU hFU ↦ separate_of_compact_preimages a b hab
    (isCompact_preimage_phi a b hX hab hC hF hFC) hU hFU

/-- If `X` is `T₁`, regular and `ω`-bounded, and `a ≠ b`, the list space is regular. -/
theorem regularSpace [T1Space X] [RegularSpace X] (hX : OmegaBounded X) (hab : a ≠ b) :
    RegularSpace (HSpace a b) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs => ?_
  obtain ⟨U, hUs, hU, hxU⟩ := mem_nhds_iff.1 hs
  obtain ⟨V, hV, hxV, hVU⟩ := totallyCountablyNormal a b hX hab {x} (countable_singleton x)
    {x} isClosed_singleton subset_closure U hU (singleton_subset_iff.2 hxU)
  exact ⟨closure V, Filter.mem_of_superset (hV.mem_nhds (hxV rfl)) subset_closure, isClosed_closure,
    hVU.trans hUs⟩

open Cardinal ListSpace

/-- A list space over a κ-bounded regular T₁ space is totally κ-normal. -/
theorem totallyKappaNormal [T1Space X] [RegularSpace X] {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    (hX : KappaBounded κ X) (hab : a ≠ b) : TotallyKappaNormal κ (HSpace a b) := by
  intro C hC F hF hFC U hU hFU
  refine separate_of_compact_preimages a b hab (fun u ↦ ?_) hU hFU
  have hT : #↥(suffixes C) ≤ κ := by
    have eq : suffixes C = ⋃ c ∈ C, {v : HSpace a b | (v : List (Pt a b)) ∈ List.tails c} := by
      ext v
      simp only [suffixes, mem_iUnion, mem_ofPred_eq, exists_prop]
      exact exists_congr fun c ↦ and_congr_right fun _ ↦ (List.mem_tails _ _).symm
    rw [eq]
    exact mk_biUnion_small hκ hC fun c _ ↦
      (le_aleph0_iff_set_countable.2 (List.finite_toSet _).countable).trans hκ
  have hh : #↥(heads (suffixes C) u) ≤ κ := by
    let f (p : Pt a b) : HSpace a b := (p :: (u : List (Pt a b)) : List (Pt a b))
    have hi : Function.Injective f := fun _ _ h ↦ List.head_eq_of_cons_eq h
    exact mk_image_le.trans ((mk_preimage_of_injective f _ hi).trans hT)
  have hsmall : #(heads (suffixes C) u ∪ {a, b} : Set X) ≤ κ :=
    (mk_union_le _ _).trans ((add_le_add hh
      ((le_aleph0_iff_set_countable.2 (Set.toFinite _).countable).trans hκ)).trans_eq
        (add_eq_self hκ))
  have hcl : closure C ⊆ hull (suffixes C) :=
    closure_minimal ((subset_suffixes C).trans (subset_hull _))
      (isClosed_hull hab fun _ _ hv ↦ suffixes_of_cons hv)
  exact (hX _ hsmall).of_isClosed_subset (hF.preimage (continuous_phi a b u))
    ((preimage_mono (hFC.trans hcl)).trans (preimage_hull_subset hab _ u))

end TopologyByExample.BardylaOsipov

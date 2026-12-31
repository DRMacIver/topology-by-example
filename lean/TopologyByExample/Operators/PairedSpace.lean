/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.LevelCone
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Separation.Regular
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Perfect
import TopologyByExample.Theorems.DiscreteFamilyExpansions
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.TinyBundle038

/-!
# Spaces of pairs

Let `Z` be a space with an involution `σ` such that any two nonempty open sets contain points
`z` and `σ z`, respectively. We give the set of orbits of `σ` the topology whose basic open sets
consist of the orbits inside an open subset of `Z`. If `Z` is Hausdorff, so is this space. The
closures of any two nonempty open sets meet, so that every continuous real function is constant.

Countability and covering properties of `Z` pass to the space of orbits. If there are always
uncountably many pairs, then no countable set can be removed to leave a totally disconnected set.
If only countably many points of a Baire space are moved, the space of orbits is of the second
category, and in many cases it is not countably metacompact.

## Main statements

* `TopologyByExample.Paired.stronglyConnectedSpace`, `locallyConnectedSpace`,
  `semiregularSpace`, `not_t25Space`.
* `TopologyByExample.Paired.sequentiallyDiscreteSpace`, `ccc`, `isMeagre_univ`,
  `metacompactSpace`, `totallyPathDisconnectedSpace`, `not_hasCountableDispersionSet`.
* `TopologyByExample.Paired.exists_countable_pairing`, `isClosed_image_preimage`,
  `hasCountableDispersionSet`, `not_isMeagre_univ`, `not_countablyMetacompactSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace Cardinal

namespace TopologyByExample

universe u

/-- Sets that are at least as large as the index set have distinct representatives. -/
theorem exists_injective_choice {ι Z : Type u} (S : ι → Set Z) (h : ∀ i, #ι ≤ #(S i)) :
    ∃ f : ι → Z, Function.Injective f ∧ ∀ i, f i ∈ S i := by
  classical
  obtain ⟨r, hr, hord⟩ := exists_ord_eq ι
  have hlt (i : ι) (g : ∀ j, r j i → Z) : ∃ z ∈ S i, ∀ j hj, g j hj ≠ z := by
    by_contra! hn
    have hle : #(S i) ≤ #{j // r j i} := by
      refine (mk_le_mk_of_subset fun z hz ↦ ?_).trans
        (mk_range_le (f := fun j : {j // r j i} ↦ g j.val j.property))
      obtain ⟨j, hj, h⟩ := hn z hz
      exact ⟨⟨j, hj⟩, h⟩
    exact (((h i).trans hle).trans_lt (card_typein_lt (r := r) i hord)).false
  choose c hcS hc using hlt
  let f : ι → Z := hr.wf.fix c
  have hf (i : ι) : f i = c i fun j _ ↦ f j := hr.wf.fix_eq c i
  refine ⟨f, fun i j hij ↦ ?_, fun i ↦ hf i ▸ hcS i _⟩
  rcases trichotomous_of r i j with hr' | rfl | hr'
  · exact absurd hij (hf j ▸ hc j (fun j _ ↦ f j) i hr')
  · rfl
  · exact absurd hij.symm (hf i ▸ hc i (fun j _ ↦ f j) j hr')

/-- The two members of each pair of an injective family are interchanged by an involution that
fixes all other points. -/
theorem exists_involution {I Z : Type*} {f : I × Bool → Z} (hf : Function.Injective f) :
    ∃ σ : Z → Z, (∀ i b, σ (f (i, b)) = f (i, !b)) ∧ (∀ z ∉ range f, σ z = z) ∧
      ∀ z, σ (σ z) = z := by
  classical
  let σ (z : Z) : Z := if h : ∃ i, f i = z then f (h.choose.1, !h.choose.2) else z
  have hσ (i : I) (b : Bool) : σ (f (i, b)) = f (i, !b) := by
    have h : ∃ j, f j = f (i, b) := ⟨_, rfl⟩
    have := hf h.choose_spec
    exact (dite_eq_left h).trans (by rw [this])
  have hfix (z : Z) (hz : z ∉ range f) : σ z = z := dite_eq_right hz
  refine ⟨σ, hσ, hfix, fun z ↦ ?_⟩
  by_cases h : z ∈ range f
  · obtain ⟨⟨i, b⟩, rfl⟩ := h
    rw [hσ, hσ, Bool.not_not]
  · rw [hfix z h, hfix z h]

/-- An involution of a space such that the pairs of a point and its image are dense in the
square. -/
structure Pairing (Z : Type*) [TopologicalSpace Z] where
  /-- The partner of a point. -/
  partner : Z → Z
  partner_partner : ∀ z, partner (partner z) = z
  dense : ∀ U V : Set Z, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
    ∃ z ∈ U, partner z ∈ V

variable {Z : Type*} [TopologicalSpace Z]

/-- The relation of being equal or partners. -/
def Pairing.setoid (P : Pairing Z) : Setoid Z where
  r a b := b = a ∨ b = P.partner a
  iseqv :=
    { refl := fun _ ↦ .inl rfl
      symm := by
        rintro a b (rfl | rfl)
        · exact .inl rfl
        · exact .inr (P.partner_partner a).symm
      trans := by
        rintro a b c (rfl | rfl) (rfl | rfl)
        · exact .inl rfl
        · exact .inr rfl
        · exact .inr rfl
        · exact .inl (P.partner_partner a) }

/-- The space of the orbits of a pairing. -/
def Paired (P : Pairing Z) := Quotient P.setoid

namespace Paired

variable {P : Pairing Z}

/-- The orbit of a point. -/
def mk (P : Pairing Z) (z : Z) : Paired P := Quotient.mk P.setoid z

theorem mk_surjective : Function.Surjective (mk P) := Quotient.mk_surjective

theorem mk_eq_mk {a b : Z} : mk P a = mk P b ↔ b = a ∨ b = P.partner a := Quotient.eq

@[simp] theorem mk_partner (a : Z) : mk P (P.partner a) = mk P a :=
  (mk_eq_mk.2 (.inr rfl)).symm

/-- The orbits inside a set. -/
def inside (P : Pairing Z) (U : Set Z) : Set (Paired P) := {q | ∀ z, mk P z = q → z ∈ U}

@[simp] theorem mk_mem_inside {U : Set Z} {a : Z} :
    mk P a ∈ inside P U ↔ a ∈ U ∧ P.partner a ∈ U := by
  refine ⟨fun h ↦ ⟨h _ rfl, h _ (mk_partner a)⟩, fun h z hz ↦ ?_⟩
  rcases mk_eq_mk.1 hz.symm with rfl | rfl
  exacts [h.1, h.2]

theorem inside_inter (U V : Set Z) : inside P (U ∩ V) = inside P U ∩ inside P V := by
  ext q
  exact ⟨fun h ↦ ⟨fun z hz ↦ (h z hz).1, fun z hz ↦ (h z hz).2⟩, fun h z hz ↦ ⟨h.1 z hz, h.2 z hz⟩⟩

theorem inside_mono {U V : Set Z} (h : U ⊆ V) : inside P U ⊆ inside P V :=
  fun _ hq z hz ↦ h (hq z hz)

instance : TopologicalSpace (Paired P) where
  IsOpen A := ∀ q ∈ A, ∃ U, IsOpen U ∧ q ∈ inside P U ∧ inside P U ⊆ A
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, fun _ _ ↦ mem_univ _, subset_univ _⟩
  isOpen_inter := by
    rintro A B hA hB q ⟨hqA, hqB⟩
    obtain ⟨U, hU, hqU, hUA⟩ := hA q hqA
    obtain ⟨V, hV, hqV, hVB⟩ := hB q hqB
    refine ⟨U ∩ V, hU.inter hV, ?_, ?_⟩ <;> rw [inside_inter]
    exacts [⟨hqU, hqV⟩, inter_subset_inter hUA hVB]
  isOpen_sUnion := by
    rintro S hS q ⟨A, hA, hq⟩
    obtain ⟨U, hU, hqU, hUA⟩ := hS A hA q hq
    exact ⟨U, hU, hqU, hUA.trans (subset_sUnion_of_mem hA)⟩

theorem isOpen_iff {A : Set (Paired P)} :
    IsOpen A ↔ ∀ q ∈ A, ∃ U, IsOpen U ∧ q ∈ inside P U ∧ inside P U ⊆ A := Iff.rfl

theorem isOpen_inside {U : Set Z} (hU : IsOpen U) : IsOpen (inside P U) :=
  fun _ hq ↦ ⟨U, hU, hq, Subset.rfl⟩

theorem mem_nhds_iff {A : Set (Paired P)} {q : Paired P} :
    A ∈ 𝓝 q ↔ ∃ U, IsOpen U ∧ q ∈ inside P U ∧ inside P U ⊆ A := by
  rw [_root_.mem_nhds_iff]
  constructor
  · rintro ⟨B, hBA, hB, hq⟩
    obtain ⟨U, hU, hqU, h⟩ := hB q hq
    exact ⟨U, hU, hqU, h.trans hBA⟩
  · rintro ⟨U, hU, hqU, h⟩
    exact ⟨_, h, isOpen_inside hU, hqU⟩

theorem nonempty_of_mem_inside {U : Set Z} {q : Paired P} (h : q ∈ inside P U) : U.Nonempty := by
  obtain ⟨a, rfl⟩ := mk_surjective q
  exact ⟨a, h a rfl⟩

/-- An orbit that meets an open set lies in the closure of the orbits inside it. -/
theorem mem_closure_inside {U : Set Z} (hU : IsOpen U) {a : Z} (ha : a ∈ closure U) :
    mk P a ∈ closure (inside P U) := by
  refine mem_closure_iff_nhds.2 fun A hA ↦ ?_
  obtain ⟨V, hV, haV, hVA⟩ := mem_nhds_iff.1 hA
  have hne : (V ∩ U).Nonempty := mem_closure_iff.1 ha V hV (haV a rfl)
  obtain ⟨z, hz, hz'⟩ := P.dense _ _ (hV.inter hU) (hV.inter hU) hne hne
  exact ⟨mk P z, hVA (mk_mem_inside.2 ⟨hz.1, hz'.1⟩), mk_mem_inside.2 ⟨hz.2, hz'.2⟩⟩

/-- Two nonempty open subsets of the base give an orbit in both closures. -/
theorem exists_common {U V : Set Z} (hU : IsOpen U) (hV : IsOpen V) (hUn : U.Nonempty)
    (hVn : V.Nonempty) : ∃ z, z ∈ U ∧ P.partner z ∈ V ∧ mk P z ∈ closure (inside P U) ∧
      mk P z ∈ closure (inside P V) := by
  obtain ⟨z, hz, hz'⟩ := P.dense U V hU hV hUn hVn
  exact ⟨z, hz, hz', mem_closure_inside hU (subset_closure hz),
    mk_partner (P := P) z ▸ mem_closure_inside hV (subset_closure hz')⟩

instance t2Space [T2Space Z] : T2Space (Paired P) := by
  refine ⟨fun q r h ↦ ?_⟩
  obtain ⟨a, rfl⟩ := mk_surjective q
  obtain ⟨b, rfl⟩ := mk_surjective r
  have hd : Disjoint ({a, P.partner a} : Set Z) {b, P.partner b} := by
    rw [Set.disjoint_left]
    rintro z hz hz'
    have h1 : mk P z = mk P a := by rcases hz with rfl | rfl <;> simp
    have h2 : mk P z = mk P b := by rcases hz' with rfl | rfl <;> simp
    exact h (h1.symm.trans h2)
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := SeparatedNhds.of_isCompact_isCompact
    (toFinite _).isCompact (toFinite _).isCompact hd
  refine ⟨_, _, isOpen_inside hU, isOpen_inside hV, mk_mem_inside.2 ⟨haU (by simp), haU (by simp)⟩,
    mk_mem_inside.2 ⟨hbV (by simp), hbV (by simp)⟩, Set.disjoint_left.2 fun r hr hr' ↦ ?_⟩
  obtain ⟨c, rfl⟩ := mk_surjective r
  exact Set.disjoint_left.1 hUV (hr c rfl) (hr' c rfl)

/-- Closed neighbourhoods of any two points meet. -/
theorem inter_nonempty_of_mem_nhds {q r : Paired P} {A B : Set (Paired P)} (hA : A ∈ 𝓝 q)
    (hB : B ∈ 𝓝 r) (hAc : IsClosed A) (hBc : IsClosed B) : (A ∩ B).Nonempty := by
  obtain ⟨U, hU, hqU, hUA⟩ := mem_nhds_iff.1 hA
  obtain ⟨V, hV, hrV, hVB⟩ := mem_nhds_iff.1 hB
  obtain ⟨z, -, -, h1, h2⟩ := exists_common (P := P) hU hV (nonempty_of_mem_inside hqU)
    (nonempty_of_mem_inside hrV)
  exact ⟨_, closure_minimal hUA hAc h1, closure_minimal hVB hBc h2⟩

instance stronglyConnectedSpace : StronglyConnectedSpace (Paired P) := by
  refine ⟨fun f q r ↦ ?_⟩
  by_contra h
  obtain ⟨A, hA, hAc, B, hB, hBc, hd⟩ : ∃ A ∈ 𝓝 (f q), IsClosed A ∧ ∃ B ∈ 𝓝 (f r), IsClosed B ∧
      Disjoint A B := by
    obtain ⟨U, hU, hUo, V, hV, hVo, hd⟩ := exists_open_nhds_disjoint_closure h
    exact ⟨_, mem_of_superset (hUo.mem_nhds hU) subset_closure, isClosed_closure, _,
      mem_of_superset (hVo.mem_nhds hV) subset_closure, isClosed_closure, hd⟩
  obtain ⟨z, h1, h2⟩ := inter_nonempty_of_mem_nhds (f.continuous.continuousAt hA)
    (f.continuous.continuousAt hB) (hAc.preimage f.continuous) (hBc.preimage f.continuous)
  exact Set.disjoint_left.1 hd h1 h2

theorem not_t25Space [Nontrivial (Paired P)] : ¬T25Space (Paired P) := fun _ ↦ by
  obtain ⟨q, r, h⟩ := exists_pair_ne (Paired P)
  obtain ⟨U, hU, hUo, V, hV, hVo, hd⟩ := exists_open_nhds_disjoint_closure h
  obtain ⟨z, h1, h2⟩ := inter_nonempty_of_mem_nhds
    (mem_of_superset (hUo.mem_nhds hU) subset_closure)
    (mem_of_superset (hVo.mem_nhds hV) subset_closure) isClosed_closure isClosed_closure
  exact Set.disjoint_left.1 hd h1 h2

theorem isPreconnected_inside {U : Set Z} (hU : IsOpen U) : IsPreconnected (inside P U) := by
  rintro A B hA hB hAB ⟨q, hqU, hqA⟩ ⟨r, hrU, hrB⟩
  obtain ⟨V, hV, hqV, hVA⟩ := hA q hqA
  obtain ⟨W, hW, hrW, hWB⟩ := hB r hrB
  have hV' : inside P (U ∩ V) ⊆ A := (inside_mono inter_subset_right).trans hVA
  have hW' : inside P (U ∩ W) ⊆ B := (inside_mono inter_subset_right).trans hWB
  obtain ⟨z, hz, hz', h1, h2⟩ := exists_common (P := P) (hU.inter hV) (hU.inter hW)
    (nonempty_of_mem_inside (by rw [inside_inter]; exact ⟨hqU, hqV⟩))
    (nonempty_of_mem_inside (by rw [inside_inter]; exact ⟨hrU, hrW⟩))
  rcases hAB (mk_mem_inside.2 ⟨hz.1, hz'.1⟩) with h | h
  · obtain ⟨s, hsA, hs⟩ := mem_closure_iff.1 h2 A hA h
    exact ⟨s, inside_mono inter_subset_left hs, hsA, hW' hs⟩
  · obtain ⟨s, hsB, hs⟩ := mem_closure_iff.1 h1 B hB h
    exact ⟨s, inside_mono inter_subset_left hs, hV' hs, hsB⟩

instance locallyConnectedSpace : LocallyConnectedSpace (Paired P) := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun q A hA ↦ ?_
  obtain ⟨U, hU, hq, h⟩ := mem_nhds_iff.1 hA
  exact ⟨_, h, isOpen_inside hU, hq, ⟨q, hq⟩, isPreconnected_inside hU⟩

instance semiregularSpace [RegularSpace Z] : SemiregularSpace (Paired P) := by
  refine .of_nhds fun q A hA ↦ ?_
  obtain ⟨U, hU, hq, h⟩ := mem_nhds_iff.1 hA
  obtain ⟨a, rfl⟩ := mk_surjective q
  have ha := mk_mem_inside.1 hq
  obtain ⟨V, hV, hVc, hVU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds ha.1)
  obtain ⟨W, hW, hWc, hWU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds ha.2)
  let O := interior V ∪ interior W
  have hO : closure O ⊆ U := (closure_minimal (union_subset_union interior_subset interior_subset)
    (hVc.union hWc)).trans (union_subset hVU hWU)
  have hOo : IsOpen O := isOpen_interior.union isOpen_interior
  refine ⟨inside P O, (isOpen_inside hOo).mem_nhds (mk_mem_inside.2
    ⟨.inl (mem_interior_iff_mem_nhds.2 hV), .inr (mem_interior_iff_mem_nhds.2 hW)⟩),
    fun r hr ↦ h fun c hc ↦ hO ?_⟩
  subst hc
  obtain ⟨T, hT, hcT, hTO⟩ := mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hr)
  by_contra hn
  have hD : IsOpen (T \ closure O) := hT.sdiff isClosed_closure
  obtain ⟨z, hz, hz'⟩ := P.dense _ _ hD hD ⟨c, hcT c rfl, hn⟩ ⟨c, hcT c rfl, hn⟩
  obtain ⟨s, hs, hs'⟩ := mem_closure_iff.1 (hTO (mk_mem_inside.2 ⟨hz.1, hz'.1⟩)) _
    (isOpen_inside hD) (mk_mem_inside.2 ⟨hz, hz'⟩)
  obtain ⟨d, rfl⟩ := mk_surjective s
  exact (hs d rfl).2 (subset_closure (hs' d rfl))

instance [Countable Z] : Countable (Paired P) := mk_surjective.countable

/-- If every infinite subset of the base contains an infinite closed set, then the convergent
sequences of orbits are eventually constant. -/
theorem sequentiallyDiscreteSpace [T1Space Z]
    (h : ∀ A : Set Z, A.Infinite → ∃ B ⊆ A, B.Infinite ∧ IsClosed B) :
    SequentiallyDiscreteSpace (Paired P) := by
  refine ⟨fun u q hu ↦ ?_⟩
  let E : Set Z := {z | mk P z ≠ q ∧ ∃ n, mk P z = u n}
  have key : ∀ B ⊆ E, IsClosed B → ∀ᶠ n in atTop, u n ∈ inside P Bᶜ := fun B hB hc ↦
    hu ((isOpen_inside hc.isOpen_compl).mem_nhds fun z hz hzB ↦ (hB hzB).1 hz)
  have hE : E.Finite := by
    by_contra hE
    obtain ⟨B, hBE, hBi, hBc⟩ := h E hE
    obtain ⟨N, hN⟩ := eventually_atTop.1 (key B hBE hBc)
    refine hBi ((((finite_lt_nat N).image u).preimage' (f := mk P) fun r _ ↦ ?_).subset
      fun z hz ↦ ?_)
    · obtain ⟨a, rfl⟩ := mk_surjective r
      refine (toFinite {a, P.partner a}).subset fun z hz ↦ ?_
      exact mk_eq_mk.1 (show mk P a = mk P z from (mem_singleton_iff.1 hz).symm)
    · obtain ⟨-, n, hn⟩ := hBE hz
      refine ⟨n, ?_, hn.symm⟩
      by_contra hn'
      exact hN n (not_lt.1 hn') z hn hz
  filter_upwards [key E Subset.rfl hE.isClosed] with n hn
  by_contra hne
  obtain ⟨z, hz⟩ := mk_surjective (u n)
  exact hn z hz ⟨hz ▸ hne, n, hz⟩

/-! ### Countability, coverings and category -/

instance [FirstCountableTopology Z] : FirstCountableTopology (Paired P) := by
  refine ⟨fun q ↦ ?_⟩
  obtain ⟨a, rfl⟩ := mk_surjective q
  obtain ⟨U, hU⟩ := (𝓝 a).exists_antitone_basis
  obtain ⟨V, hV⟩ := (𝓝 (P.partner a)).exists_antitone_basis
  refine (HasCountableBasis.mk (p := fun _ : ℕ ↦ True)
    (s := fun n ↦ inside P (interior (U n) ∪ interior (V n)))
    ⟨fun A ↦ ⟨fun hA ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩ (to_countable _)).isCountablyGenerated
  · obtain ⟨O, hO, haO, h⟩ := mem_nhds_iff.1 hA
    have ha := mk_mem_inside.1 haO
    obtain ⟨m, -, hm⟩ := hU.toHasBasis.mem_iff.1 (hO.mem_nhds ha.1)
    obtain ⟨n, -, hn⟩ := hV.toHasBasis.mem_iff.1 (hO.mem_nhds ha.2)
    refine ⟨max m n, trivial, (inside_mono (union_subset ?_ ?_)).trans h⟩
    · exact interior_subset.trans ((hU.antitone (le_max_left m n)).trans hm)
    · exact interior_subset.trans ((hV.antitone (le_max_right m n)).trans hn)
  · refine mem_nhds_iff.2 ⟨_, isOpen_interior.union isOpen_interior, mk_mem_inside.2 ⟨?_, ?_⟩, hn⟩
    · exact .inl (mem_interior_iff_mem_nhds.2 (hU.toHasBasis.mem_of_mem trivial))
    · exact .inr (mem_interior_iff_mem_nhds.2 (hV.toHasBasis.mem_of_mem trivial))

/-- The countable chain condition passes to the space of pairs. -/
theorem ccc (h : ∀ S : Set (Set Z), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
    S.Countable) (S : Set (Set (Paired P))) (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  have key : ∀ s ∈ S, ∃ U : Set Z, IsOpen U ∧ U.Nonempty ∧ inside P U ⊆ s := fun s hs ↦ by
    obtain ⟨q, hq⟩ := (hS s hs).2
    obtain ⟨U, hU, hqU, hUs⟩ := (hS s hs).1 q hq
    exact ⟨U, hU, nonempty_of_mem_inside hqU, hUs⟩
  choose! U hU hUn hUs using key
  have hdis : ∀ s ∈ S, ∀ t ∈ S, s ≠ t → Disjoint (U s) (U t) := fun s hs t ht hst ↦ by
    by_contra hn
    have hne := Set.not_disjoint_iff_nonempty_inter.1 hn
    have ho := (hU s hs).inter (hU t ht)
    obtain ⟨z, hz, hz'⟩ := P.dense _ _ ho ho hne hne
    exact Set.disjoint_left.1 (hd hs ht hst) (hUs s hs (mk_mem_inside.2 ⟨hz.1, hz'.1⟩))
      (hUs t ht (mk_mem_inside.2 ⟨hz.2, hz'.2⟩))
  refine countable_of_injective_of_countable_image (f := U) (fun s hs t ht hst ↦ ?_)
    (h (U '' S) ?_ ?_)
  · by_contra hn
    have := hdis s hs t ht hn
    rw [hst, disjoint_self] at this
    exact (hUn t ht).ne_empty this
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨hU s hs, hUn s hs⟩
  · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hst
    exact hdis s hs t ht fun h ↦ hst (h ▸ rfl)

/-- The space of pairs of a meagre space is meagre. -/
theorem isMeagre_univ (h : IsMeagre (univ : Set Z)) : IsMeagre (univ : Set (Paired P)) := by
  obtain ⟨S, hS, hSc, hSu⟩ := isMeagre_iff_countable_union_isNowhereDense.1 h
  refine isMeagre_iff_countable_union_isNowhereDense.2
    ⟨(fun s ↦ (inside P (closure s)ᶜ)ᶜ) '' S, ?_, hSc.image _, fun q _ ↦ ?_⟩
  · rintro _ ⟨s, hs, rfl⟩
    rw [IsNowhereDense, (isOpen_inside isClosed_closure.isOpen_compl).isClosed_compl.closure_eq]
    refine eq_empty_of_forall_notMem fun q hq ↦ ?_
    obtain ⟨U, hU, hqU, h⟩ := mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hq)
    have hne : (U \ closure s).Nonempty := by
      by_contra hn
      have := interior_maximal (sdiff_eq_empty.1 (not_nonempty_iff_eq_empty.1 hn)) hU
      rw [hS s hs] at this
      exact (nonempty_of_mem_inside hqU).ne_empty (subset_empty_iff.1 this)
    have ho : IsOpen (U \ closure s) := hU.sdiff isClosed_closure
    obtain ⟨z, hz, hz'⟩ := P.dense _ _ ho ho hne hne
    exact h (mk_mem_inside.2 ⟨hz.1, hz'.1⟩) (mk_mem_inside.2 ⟨hz.2, hz'.2⟩)
  · obtain ⟨a, rfl⟩ := mk_surjective q
    obtain ⟨s, hs, ha⟩ := hSu (mem_univ a)
    exact ⟨_, ⟨s, hs, rfl⟩, fun hq ↦ (hq a rfl) (subset_closure ha)⟩

/-- A `T₁` space in which all paths have countable images is totally path disconnected. -/
theorem totallyPathDisconnectedSpace_of_countable {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    (h : ∀ a b : Y, ∀ γ : Path a b, (range γ).Countable) : TotallyPathDisconnectedSpace Y := by
  refine ⟨fun q r ⟨γ⟩ ↦ ?_⟩
  have : Countable (range γ) := (h q r γ).to_subtype
  have : TotallyPathDisconnectedSpace (range γ) := TotallyPathDisconnectedSpace.of_countable
  let δ : Path (X := range γ) ⟨q, 0, γ.source⟩ ⟨r, 1, γ.target⟩ :=
    { toFun := fun t ↦ ⟨γ t, mem_range_self t⟩
      continuous_toFun := γ.continuous.subtype_mk _
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  exact congrArg Subtype.val (this.eq_of_joined _ _ ⟨δ⟩)

section PointFinite

variable {O : Z → Set Z}

/-- Neighbourhoods of the points of a space such that each point lies in finitely many of them give
such neighbourhoods in the space of pairs. -/
theorem exists_pointFinite (ho : ∀ z, IsOpen (O z) ∧ z ∈ O z) (hf : ∀ y, {z | y ∈ O z}.Finite) :
    ∃ N : Paired P → Set (Paired P), (∀ q, IsOpen (N q) ∧ q ∈ N q) ∧
      ∀ r, {q | r ∈ N q}.Finite := by
  let N (q : Paired P) : Set (Paired P) := inside P (⋃ z ∈ mk P ⁻¹' {q}, O z)
  refine ⟨N, fun q ↦ ⟨isOpen_inside (isOpen_biUnion fun z _ ↦ (ho z).1), fun z hz ↦
    mem_biUnion (x := z) hz (ho z).2⟩, fun r ↦ ?_⟩
  obtain ⟨a, rfl⟩ := mk_surjective r
  refine ((hf a).image (mk P)).subset fun q hq ↦ ?_
  obtain ⟨z, hz, ha⟩ := mem_iUnion₂.1 (hq a rfl)
  exact ⟨z, ha, hz⟩

theorem metacompactSpace (ho : ∀ z, IsOpen (O z) ∧ z ∈ O z) (hf : ∀ y, {z | y ∈ O z}.Finite) :
    MetacompactSpace (Paired P) := by
  obtain ⟨N, hN, hNf⟩ := exists_pointFinite (P := P) ho hf
  exact metacompactSpace_of_pointFinite_nhds hN hNf

/-- Under the same hypothesis the continuous image of a separable space is countable. -/
theorem countable_range {Y : Type*} [TopologicalSpace Y] [SeparableSpace Y]
    (ho : ∀ z, IsOpen (O z) ∧ z ∈ O z) (hf : ∀ y, {z | y ∈ O z}.Finite) {f : Y → Paired P}
    (hc : Continuous f) : (range f).Countable := by
  obtain ⟨N, hN, hNf⟩ := exists_pointFinite (P := P) ho hf
  obtain ⟨D, hD, hDd⟩ := exists_countable_dense Y
  refine (hD.biUnion fun d _ ↦ (hNf (f d)).countable).mono ?_
  rintro _ ⟨y, rfl⟩
  obtain ⟨d, hd, hdD⟩ := hDd.inter_open_nonempty _ ((hN (f y)).1.preimage hc) ⟨y, (hN (f y)).2⟩
  exact mem_biUnion hdD hd

theorem not_separableSpace [Uncountable Z] (ho : ∀ z, IsOpen (O z) ∧ z ∈ O z)
    (hf : ∀ y, {z | y ∈ O z}.Finite) : ¬SeparableSpace (Paired P) := fun _ ↦ by
  have h := countable_range (P := P) ho hf continuous_id
  refine not_countable_univ (α := Z) ((h.biUnion (t := fun q _ ↦ mk P ⁻¹' {q}) fun q _ ↦ ?_).mono
    fun z _ ↦ mem_biUnion (x := mk P z) (mem_range_self (f := id) _) rfl)
  obtain ⟨a, rfl⟩ := mk_surjective q
  exact (toFinite {a, P.partner a}).countable.mono fun z hz ↦
    mk_eq_mk.1 (show mk P a = mk P z from (mem_singleton_iff.1 hz).symm)

theorem totallyPathDisconnectedSpace [T2Space Z] (ho : ∀ z, IsOpen (O z) ∧ z ∈ O z)
    (hf : ∀ y, {z | y ∈ O z}.Finite) : TotallyPathDisconnectedSpace (Paired P) :=
  totallyPathDisconnectedSpace_of_countable fun _ _ γ ↦
    countable_range (P := P) ho hf γ.continuous

end PointFinite

/-- If the points of an uncountable set have neighbourhoods that contain no other point of the set,
and every point has a neighbourhood that contains at most one point of the set, then the space of
pairs is not Lindelöf. -/
theorem not_lindelofSpace {T : Set Z} (hT : ¬T.Countable)
    (h : ∀ z, ∃ U, IsOpen U ∧ z ∈ U ∧ (U ∩ T).Subsingleton) :
    ¬LindelofSpace (Paired P) := fun _ ↦ by
  choose U hU hzU hUT using h
  obtain ⟨C, hC, hCu⟩ := isLindelof_univ.elim_countable_subcover
    (fun z : Z ↦ inside P (U z ∪ U (P.partner z)))
    (fun z ↦ isOpen_inside ((hU _).union (hU _))) fun q _ ↦ by
      obtain ⟨a, rfl⟩ := mk_surjective q
      exact mem_iUnion.2 ⟨a, mk_mem_inside.2 ⟨.inl (hzU _), .inr (hzU _)⟩⟩
  refine hT ((hC.biUnion fun z _ ↦
    (hUT z).countable.union (hUT (P.partner z)).countable).mono fun t ht ↦ ?_)
  obtain ⟨z, hz, htz⟩ := mem_iUnion₂.1 (hCu (mem_univ (mk P t)))
  exact mem_biUnion hz ((htz t rfl).imp (⟨·, ht⟩) (⟨·, ht⟩))

/-- If any two nonempty open sets have uncountably many pairs between them, then no countable set is
a dispersion set. -/
theorem not_hasCountableDispersionSet [Nonempty Z] [Uncountable Z]
    (h : ∀ D : Set Z, D.Countable → ∀ U V : Set Z, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
      ∃ z ∈ U, P.partner z ∈ V ∧ z ∉ D) : ¬HasCountableDispersionSet (Paired P) := by
  rintro ⟨D, hD, hDd⟩
  have hD' : (mk P ⁻¹' D).Countable := by
    refine (hD.biUnion (t := fun q _ ↦ mk P ⁻¹' {q}) fun q _ ↦ ?_).mono
      fun z hz ↦ mem_biUnion (x := mk P z) hz rfl
    obtain ⟨a, rfl⟩ := mk_surjective q
    exact (toFinite {a, P.partner a}).countable.mono fun z hz ↦
      mk_eq_mk.1 (show mk P a = mk P z from (mem_singleton_iff.1 hz).symm)
  have hpre : IsPreconnected Dᶜ := by
    rintro A B hA hB hAB ⟨q, hqD, hqA⟩ ⟨r, hrD, hrB⟩
    obtain ⟨U, hU, hqU, hUA⟩ := hA q hqA
    obtain ⟨V, hV, hrV, hVB⟩ := hB r hrB
    obtain ⟨z, hz, hz', hzD⟩ := h _ hD' U V hU hV (nonempty_of_mem_inside hqU)
      (nonempty_of_mem_inside hrV)
    have key : ∀ {W C : Set _} {a : Z}, IsOpen W → a ∈ W → mk P a = mk P z → IsOpen C →
        mk P z ∈ C → ∃ s ∈ Dᶜ, s ∈ C ∧ s ∈ inside P W := fun {W C a} hW ha hq hC hzC ↦ by
      obtain ⟨O, hO, hzO, hOC⟩ := hC _ hzC
      have hne : (O ∩ W).Nonempty := ⟨a, hzO a hq, ha⟩
      obtain ⟨y, hy, hy', hyD⟩ := h _ hD' _ _ (hO.inter hW) (hO.inter hW) hne hne
      exact ⟨mk P y, hyD, hOC (mk_mem_inside.2 ⟨hy.1, hy'.1⟩), mk_mem_inside.2 ⟨hy.2, hy'.2⟩⟩
    rcases hAB hzD with hzA | hzB
    · obtain ⟨s, hsD, hsA, hs⟩ := key hV hz' (mk_partner z) hA hzA
      exact ⟨s, hsD, hsA, hVB hs⟩
    · obtain ⟨s, hsD, hsB, hs⟩ := key hU hz rfl hB hzB
      exact ⟨s, hsD, hUA hs, hsB⟩
  have hs : (Dᶜ).Subsingleton := hDd _ Subset.rfl hpre
  obtain ⟨z, -, -, hz⟩ := h _ hD' univ univ isOpen_univ isOpen_univ univ_nonempty univ_nonempty
  refine not_countable_univ (α := Z) ((hD'.union (toFinite {z, P.partner z}).countable).mono
    fun y _ ↦ ?_)
  by_cases hy : mk P y ∈ D
  · exact .inl hy
  · exact .inr (mk_eq_mk.1 (hs (show mk P z ∈ Dᶜ from hz) hy))

/-- The space of pairs of a space with continuum many points has continuum many points. -/
theorem mk_eq_continuum (h : #Z = 𝔠) : #(Paired P) = 𝔠 := by
  refine le_antisymm (h ▸ mk_le_of_surjective mk_surjective) ?_
  by_contra! hlt
  have h' : #Z ≤ #(Paired P) * ℵ₀ := mk_le_mk_mul_of_mk_preimage_le (mk P) fun q : Paired P ↦ by
    obtain ⟨a, rfl⟩ := mk_surjective q
    exact ((toFinite {a, P.partner a}).countable.mono fun z hz ↦
      mk_eq_mk.1 (show mk P a = mk P z from (show mk P z = mk P a from hz).symm)).le_aleph0
  rw [h] at h'
  exact h'.not_gt (mul_lt_of_lt aleph0_le_continuum hlt aleph0_lt_continuum)

instance [SecondCountableTopology Z] : SecondCountableTopology (Paired P) := by
  have hB := isBasis_countableBasis Z
  refine (isTopologicalBasis_of_isOpen_of_nhds
    (s := (fun p : Set Z × Set Z ↦ inside P (p.1 ∪ p.2)) '' (countableBasis Z ×ˢ countableBasis Z))
    ?_ fun q A hq hA ↦ ?_).secondCountableTopology
    (((countable_countableBasis Z).prod (countable_countableBasis Z)).image _)
  · rintro _ ⟨p, hp, rfl⟩
    exact isOpen_inside ((hB.isOpen hp.1).union (hB.isOpen hp.2))
  · obtain ⟨a, rfl⟩ := mk_surjective q
    obtain ⟨O, hO, haO, h⟩ := hA _ hq
    have ha := mk_mem_inside.1 haO
    obtain ⟨U, hU, haU, hUO⟩ := hB.exists_subset_of_mem_open ha.1 hO
    obtain ⟨V, hV, haV, hVO⟩ := hB.exists_subset_of_mem_open ha.2 hO
    exact ⟨_, ⟨(U, V), ⟨hU, hV⟩, rfl⟩, mk_mem_inside.2 ⟨.inl haU, .inr haV⟩,
      (inside_mono (union_subset hUO hVO)).trans h⟩

/-! ### Compact subsets -/

/-- The union of a compact set of pairs is closed for every coarser Hausdorff topology, and in
every larger Hausdorff space. -/
theorem isClosed_image_preimage {Y : Type*} [TopologicalSpace Y] [T2Space Y] {e : Z → Y}
    (he : Continuous e) {K : Set (Paired P)} (hK : IsCompact K) :
    IsClosed (e '' (mk P ⁻¹' K)) := by
  refine isClosed_of_closure_subset fun w hw ↦ ?_
  by_contra hwK
  have key (q : K) : ∃ O : Set Z, IsOpen O ∧ q.val ∈ inside P O ∧ w ∉ closure (e '' O) := by
    obtain ⟨q, hq⟩ := q
    obtain ⟨a, rfl⟩ := mk_surjective q
    have h1 : e a ≠ w := fun h ↦ hwK ⟨a, hq, h⟩
    have h2 : e (P.partner a) ≠ w := fun h ↦ hwK ⟨_, by rwa [mem_preimage, mk_partner], h⟩
    obtain ⟨U, U', hU, hU', haU, hwU, hd⟩ := t2_separation h1
    obtain ⟨V, V', hV, hV', haV, hwV, hd'⟩ := t2_separation h2
    refine ⟨e ⁻¹' (U ∪ V), (hU.union hV).preimage he, mk_mem_inside.2 ⟨.inl haU, .inr haV⟩,
      fun h ↦ ?_⟩
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.1 h _ (hU'.inter hV') ⟨hwU, hwV⟩
    rcases image_preimage_subset _ _ hy' with h | h
    exacts [Set.disjoint_left.1 hd h hy.1, Set.disjoint_left.1 hd' h hy.2]
  choose O hO hqO hwO using key
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun q : K ↦ inside P (O q))
    (fun q ↦ isOpen_inside (hO q)) fun q hq ↦ mem_iUnion.2 ⟨⟨q, hq⟩, hqO _⟩
  have hsub : e '' (mk P ⁻¹' K) ⊆ ⋃ q ∈ t, e '' O q := by
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨q, hq, h⟩ := mem_iUnion₂.1 (ht hz)
    exact mem_biUnion hq (mem_image_of_mem e (h z rfl))
  have h := closure_mono hsub hw
  rw [t.closure_biUnion] at h
  obtain ⟨q, -, hq⟩ := mem_iUnion₂.1 h
  exact hwO q hq

/-! ### Countably many pairs -/

/-- A second-countable `T₁` space without isolated points has a pairing that moves only countably
many points. -/
theorem exists_countable_pairing {Z : Type} [TopologicalSpace Z] [SecondCountableTopology Z]
    [T1Space Z] [PerfectSpace Z] : ∃ P : Pairing Z, {z | P.partner z ≠ z}.Countable := by
  let B := {U : Set Z // U ∈ countableBasis Z ∧ U.Nonempty}
  have hB := isBasis_countableBasis Z
  have : Countable B := ((countable_countableBasis Z).mono (sep_subset _ _)).to_subtype
  obtain ⟨f, hf, hfS⟩ := exists_injective_choice
    (fun i : (B × B) × Bool ↦ if i.2 then i.1.1.val else i.1.2.val) fun i ↦ by
      have hinf (U : B) : U.val.Infinite :=
        infinite_of_mem_nhds U.property.2.some ((hB.isOpen U.property.1).mem_nhds
          U.property.2.some_mem)
      refine (mk_le_aleph0 (α := (B × B) × Bool)).trans (infinite_iff.1 ?_)
      split_ifs
      exacts [(hinf _).to_subtype, (hinf _).to_subtype]
  obtain ⟨σ, hσ, hfix, hσσ⟩ := exists_involution hf
  refine ⟨⟨σ, hσσ, fun U V hU hV hUn hVn ↦ ?_⟩, (Set.countable_range f).mono fun z hz ↦ by
    by_contra h
    exact hz (hfix z h)⟩
  obtain ⟨u, hu⟩ := hUn
  obtain ⟨v, hv⟩ := hVn
  obtain ⟨U', hU', huU, h1⟩ := hB.exists_subset_of_mem_open hu hU
  obtain ⟨V', hV', hvV, h2⟩ := hB.exists_subset_of_mem_open hv hV
  let i : B × B := (⟨U', hU', u, huU⟩, ⟨V', hV', v, hvV⟩)
  refine ⟨f (i, true), h1 (hfS (i, true)), ?_⟩
  rw [hσ]
  exact h2 (hfS (i, false))

/-- The complement of a countable set is residual in a `T₁` space without isolated points. -/
theorem residual_compl_of_countable [T1Space Z] [PerfectSpace Z] {A : Set Z} (hA : A.Countable) :
    Aᶜ ∈ residual Z := by
  have : Countable A := hA.to_subtype
  have h : (⋂ x : A, {x.val}ᶜ) ∈ residual Z := countable_iInter_mem.2 fun x ↦
    residual_of_dense_open isOpen_compl_singleton (dense_compl_singleton x.val)
  exact mem_of_superset h fun x hx hxA ↦ mem_iInter.1 hx ⟨x, hxA⟩ rfl

section CountablyMany

variable (hM : {z | P.partner z ≠ z}.Countable)
include hM

/-- If only countably many points of a totally disconnected space are moved, their pairs form a
dispersion set. -/
theorem hasCountableDispersionSet [TotallyDisconnectedSpace Z] :
    HasCountableDispersionSet (Paired P) := by
  refine ⟨mk P '' {z | P.partner z ≠ z}, hM.image _, fun t ht hpre ↦ ?_⟩
  obtain ⟨o, hout⟩ : ∃ o : Paired P → Z, ∀ q, mk P (o q) = q :=
    ⟨fun q ↦ (mk_surjective q).choose, fun q ↦ (mk_surjective q).choose_spec⟩
  have hc : ContinuousOn o t := fun q hq ↦ by
    refine ContinuousAt.continuousWithinAt fun N hN ↦ ?_
    obtain ⟨U, hUN, hU, hqU⟩ := _root_.mem_nhds_iff.1 hN
    have hfix : P.partner (o q) = o q := by
      by_contra h
      exact ht hq ⟨_, h, hout q⟩
    refine mem_nhds_iff.2 ⟨U, hU, ?_, fun r hr ↦ hUN (hr _ (hout r))⟩
    rw [← hout q]
    exact mk_mem_inside.2 ⟨hqU, hfix.symm ▸ hqU⟩
  have h := (hpre.image _ hc).subsingleton
  exact fun q hq r hr ↦ by
    rw [← hout q, ← hout r, h (mem_image_of_mem _ hq) (mem_image_of_mem _ hr)]

variable [BaireSpace Z] [T1Space Z] [PerfectSpace Z]

/-- If only countably many points of a Baire space without isolated points are moved, the space of
pairs is of the second category. -/
theorem not_isMeagre_univ [Nonempty Z] : ¬IsMeagre (univ : Set (Paired P)) := fun h ↦ by
  obtain ⟨S, hS, hSc, hSu⟩ := isMeagre_iff_countable_union_isNowhereDense.1 h
  have hnd : ∀ s ∈ S, IsNowhereDense {z | P.partner z = z ∧ mk P z ∈ s} := fun s hs ↦ by
    by_contra hn
    obtain hne : (interior (closure {z | P.partner z = z ∧ mk P z ∈ s})).Nonempty :=
      ne_empty_iff_nonempty.1 hn
    set U := interior (closure {z | P.partner z = z ∧ mk P z ∈ s})
    have hU : IsOpen U := isOpen_interior
    obtain ⟨z, hz, hz'⟩ := P.dense U U hU hU hne hne
    have hnot : ¬inside P U ⊆ closure s := fun h ↦ by
      have h' := interior_maximal h (isOpen_inside hU) (mk_mem_inside.2 ⟨hz, hz'⟩)
      rw [hS s hs] at h'
      exact h'
    obtain ⟨q, hqU, hq⟩ := not_subset.1 hnot
    obtain ⟨V, hV, hqV, hVs⟩ := mem_nhds_iff.1 (isClosed_closure.isOpen_compl.mem_nhds hq)
    obtain ⟨a, rfl⟩ := mk_surjective q
    obtain ⟨y, hy, hfix, hys⟩ := mem_closure_iff.1 (interior_subset (hqU a rfl)) _ hV (hqV a rfl)
    exact hVs (mk_mem_inside.2 ⟨hy, hfix.symm ▸ hy⟩) (subset_closure hys)
  have hm : IsMeagre (univ : Set Z) := by
    have h1 : IsMeagre (⋃ s ∈ S, {z | P.partner z = z ∧ mk P z ∈ s}) :=
      isMeagre_biUnion hSc fun s hs ↦ (hnd s hs).isMeagre
    have h2 : IsMeagre {z | P.partner z ≠ z} := residual_compl_of_countable hM
    refine (h1.union h2).mono fun z _ ↦ ?_
    by_cases hz : P.partner z = z
    · obtain ⟨s, hs, h⟩ := hSu (mem_univ (mk P z))
      exact .inl (mem_biUnion hs ⟨hz, h⟩)
    · exact .inr hz
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty hm

/-- Let only countably many points of a Baire space without isolated points be moved. If there are
points `a k` whose partners form a locally finite family and whose tails are dense in some nonempty
open set, then the space of pairs is not countably metacompact. -/
theorem not_countablyMetacompactSpace {W : Set Z} (hW : IsOpen W) (hWn : W.Nonempty) {a : ℕ → Z}
    (ha : ∀ n, W ⊆ closure (a '' Ici n)) (hl : LocallyFinite fun k ↦ {P.partner (a k)}) :
    ¬CountablyMetacompactSpace (Paired P) := fun _ ↦ by
  let F (n : ℕ) : Set (Paired P) := (fun k ↦ mk P (a k)) '' Ici n
  have hF (n : ℕ) : IsClosed (F n) := by
    have hc : IsClosed (⋃ k : Ici n, {P.partner (a k.val)}) :=
      (hl.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_singleton
    refine isOpen_compl_iff.1 fun q hq ↦ ⟨_, hc.isOpen_compl, fun z hz hzF ↦ ?_, fun r hr hrF ↦ ?_⟩
    · obtain ⟨⟨k, hk⟩, h⟩ := mem_iUnion.1 hzF
      refine hq ⟨k, hk, ?_⟩
      rw [← show mk P z = q from hz, show z = _ from h, mk_partner]
    · obtain ⟨k, hk, rfl⟩ := hrF
      exact hr _ (mk_partner _) (mem_iUnion.2 ⟨⟨k, hk⟩, rfl⟩)
  have hi : (⋂ n, F n) = ∅ := eq_empty_of_forall_notMem fun q hq ↦ by
    obtain ⟨z, rfl⟩ := mk_surjective q
    have hfin := (hl.point_finite z).union (hl.point_finite (P.partner z))
    obtain ⟨n, hn⟩ := hfin.bddAbove
    obtain ⟨k, hk, h⟩ := mem_iInter.1 hq (n + 1)
    have h' : mk P z = mk P (P.partner (a k)) := (h.symm).trans (mk_partner _).symm
    have := hn (show k ∈ _ from (mk_eq_mk.1 h').imp (fun h ↦ h.symm) fun h ↦ h.symm)
    exact absurd (mem_Ici.1 hk) (by omega)
  obtain ⟨G, hG, hFG, -, hGi⟩ := PortAdjunction.exists_antitone_open_envelopes F hF
    (fun m n h ↦ image_mono (Ici_subset_Ici.2 h)) hi
  have key (n k : ℕ) (hk : k ∈ Ici n) : ∃ O, IsOpen O ∧ a k ∈ O ∧ inside P O ⊆ G n := by
    obtain ⟨O, hO, h1, h2⟩ := mem_nhds_iff.1 ((hG n).mem_nhds (hFG n ⟨k, hk, rfl⟩))
    exact ⟨O, hO, h1 _ rfl, h2⟩
  choose O hO haO hOG using key
  let D (n : ℕ) : Set Z := (⋃ (k) (hk : k ∈ Ici n), O n k hk) ∪ (closure W)ᶜ
  have hD (n : ℕ) : IsOpen (D n) :=
    (isOpen_iUnion fun k ↦ isOpen_iUnion fun hk ↦ hO n k hk).union isClosed_closure.isOpen_compl
  have hDd (n : ℕ) : Dense (D n) := fun z ↦ by
    by_cases hz : z ∈ closure W
    · refine closure_mono ?_ (closure_minimal (ha n) isClosed_closure hz)
      rintro _ ⟨k, hk, rfl⟩
      exact .inl (mem_iUnion₂.2 ⟨k, hk, haO n k hk⟩)
    · exact subset_closure (.inr hz)
  have hr : (⋂ n, D n) ∩ {z | P.partner z ≠ z}ᶜ ∈ residual Z :=
    inter_mem (countable_iInter_mem.2 fun n ↦ residual_of_dense_open (hD n) (hDd n))
      (residual_compl_of_countable hM)
  obtain ⟨z, hzW, hzD, hz⟩ := (dense_of_mem_residual hr).inter_open_nonempty W hW hWn
  have hfix : P.partner z = z := not_not.1 hz
  refine (hGi ▸ mem_iInter.2 fun n ↦ ?_ : mk P z ∈ (∅ : Set (Paired P)))
  rcases mem_iInter.1 hzD n with h | h
  · obtain ⟨k, hk, hzO⟩ := mem_iUnion₂.1 h
    exact hOG n k hk (mk_mem_inside.2 ⟨hzO, hfix.symm ▸ hzO⟩)
  · exact absurd (subset_closure hzW) h

end CountablyMany

end Paired

end TopologyByExample

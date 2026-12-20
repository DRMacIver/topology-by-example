/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Theorems.DeltaPytkeev
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.LocalCompactTests
import all TopologyByExample.Theorems.LocalPiBases
import TopologyByExample.Spaces.OmegaOne

/-!
# The Pytkeev property from compactness and countable tightness

Adapt the cover construction of `LocalPiBases` to keep an infinite trace
of a given set outside each finite selection. Countable tightness then
provides countably many families of infinite subsets witnessing the
Pytkeev property.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster, adapting work by Codex under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PytkeevSpace

variable {X : Type*} [TopologicalSpace X] {S : Set X}

private def Witness (S : Set X) (x : X) : Prop :=
  ∃ B : Set (Set X), B.Countable ∧ (∀ b ∈ B, b ⊆ S ∧ b.Infinite) ∧
    ∀ U : Set X, IsOpen U → x ∈ U → ∃ b ∈ B, b ⊆ U

-- Protect every infinite remainder by also testing all of its cofinite subsets.
private theorem choose_cover {O : Set X} (hs : S.Countable)
    (hn : ∀ x ∈ O, ¬ Witness S x)
    {V : ℕ → Set X} (hne : (V 0).Nonempty) (hw : WayBelowOpen (V 0) O)
    (P : Set (Set X)) (hp : P.Countable) :
    ∃ A : ℕ → Set X, (∀ i, IsOpen (A i)) ∧ (∃ n : ℕ, ∀ x ∈ V 0, ∃ i < n, x ∈ A i) ∧
      ∀ m D, D.Finite → D ⊆ P → ((S ∩ V m) \ ⋃₀ D).Infinite →
        ∀ i, ((S ∩ V m) \ ⋃₀ insert (A i) D).Infinite := by
  classical
  let T := {D : Set (Set X) | D.Finite ∧ D ⊆ P}
  let H := {F : Set X | F.Finite ∧ F ⊆ S}
  have ht : T.Countable := countable_ofPred_finite_subset hp
  have hh : H.Countable := countable_ofPred_finite_subset hs
  let R (m : ℕ) (D : Set (Set X)) (F : Set X) := ((S ∩ V m) \ ⋃₀ D) \ F
  let B := {b ∈ ⋃ m, ⋃ D ∈ T, R m D '' H | b.Infinite}
  have hb : B.Countable :=
    (countable_iUnion fun m ↦ ht.biUnion fun D _ ↦ hh.image (R m D)).mono fun _ h ↦ h.1
  have choose_one (x : O) : ∃ A : Set X, IsOpen A ∧ x.val ∈ A ∧
      ∀ b ∈ B, ¬ b ⊆ A := by
    have hbad : ¬ ∀ U : Set X, IsOpen U → x.val ∈ U → ∃ b ∈ B, b ⊆ U := by
      intro hall
      refine hn x x.property ⟨B, hb, ?_, hall⟩
      rintro b ⟨h, hinf⟩
      obtain ⟨m, hm⟩ := mem_iUnion.mp h
      obtain ⟨D, -, F, -, rfl⟩ := mem_iUnion₂.mp hm
      exact ⟨fun _ h ↦ h.1.1.1, hinf⟩
    push Not at hbad
    exact hbad
  choose U hu hx hmiss using choose_one
  obtain ⟨D, hd, hf, hcov⟩ := hw.2 (range U)
    (by rintro _ ⟨x, rfl⟩; exact hu x)
    (fun x hxo ↦ mem_sUnion.mpr ⟨_, mem_range_self ⟨x, hxo⟩, hx ⟨x, hxo⟩⟩)
  obtain ⟨x, hx⟩ := hne
  obtain ⟨u, hud, -⟩ := mem_sUnion.mp (hcov hx)
  obtain ⟨A, hA⟩ := hf.countable.exists_eq_range ⟨u, hud⟩
  have ha (i) : ∃ y : O, U y = A i := hd (hA.symm ▸ mem_range_self i)
  refine ⟨A, ?_, ?_, ?_⟩
  · intro i
    obtain ⟨y, hy⟩ := ha i
    rw [← hy]
    exact hu y
  · obtain ⟨F, -, hF, he⟩ := hf.exists_subset_finite_image_eq
      (show D ⊆ A '' univ by rw [image_univ, hA])
    obtain ⟨n, hn⟩ := hF.bddAbove
    refine ⟨n + 1, fun y hy ↦ ?_⟩
    obtain ⟨u, hud, hyu⟩ := mem_sUnion.mp (hcov hy)
    obtain ⟨i, hi, rfl⟩ := (show u ∈ A '' F from he.symm ▸ hud)
    exact ⟨i, Nat.lt_succ_of_le (hn hi), hyu⟩
  intro m E hfin hes h i hi
  obtain ⟨y, hy⟩ := ha i
  rw [sUnion_insert, ← hy] at hi
  let F := (S ∩ V m) \ (U y ∪ ⋃₀ E)
  have hF : F ∈ H := ⟨hi, fun _ h ↦ h.1.1⟩
  apply hmiss y (R m E F)
    ⟨mem_iUnion.mpr ⟨m, mem_iUnion₂.mpr ⟨E, ⟨hfin, hes⟩, mem_image_of_mem _ hF⟩⟩,
      h.sdiff hi⟩
  exact fun _ hz ↦ by_contra fun h' ↦ hz.2 ⟨hz.1.1, fun h ↦ h.elim h' hz.1.2⟩

variable [CountablyTightSpace X]

private theorem witness_of_wayBelow {O : Set X} {V : ℕ → Set X} (hs : S.Countable)
    (hne : ∀ m, (S ∩ V m).Infinite) (hw : WayBelowOpen (V 0) O)
    (hstep : ∀ m, WayBelowOpen (V (m + 1)) (V m)) :
    ∃ y ∈ O, Witness S y := by
  classical
  by_contra hn
  have h0 : (V 0).Nonempty := (hne 0).nonempty.mono inter_subset_right
  choose! step ho hcov hkeep using choose_cover hs (fun y hy h ↦ hn ⟨y, hy, h⟩) h0 hw
  let A : OmegaOne → ℕ → Set X := (wellFounded_lt (α := OmegaOne)).fix
    (fun a rec ↦ step (⋃ b : Iio a, range (rec b b.property)))
  let P (a : OmegaOne) := ⋃ b : Iio a, range (A b)
  have ha (a : OmegaOne) : A a = step (P a) := WellFounded.fix_eq _ _ _
  have hp (a) : (P a).Countable := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact countable_iUnion fun b ↦ countable_range _
  refine CountablePiCharacter.no_covers (A := A) hstep (fun a ↦ ha a ▸ ho _ (hp a))
    (fun a ↦ ha a ▸ hcov _ (hp a)) ?_
  intro m F hf f
  let U (a : OmegaOne) := A a (f a)
  have hsmall (s : Finset OmegaOne) : ((S ∩ V m) \ ⋃₀ (U '' (s : Set OmegaOne))).Infinite := by
    refine s.induction_on_max (by simpa using hne m) ?_
    intro a t ht ih
    have hsub : U '' (t : Set OmegaOne) ⊆ P a := by
      rintro _ ⟨b, hb, rfl⟩
      exact mem_iUnion.mpr ⟨⟨b, ht b hb⟩, mem_range_self _⟩
    rw [Finset.coe_insert, image_insert_eq, show U a = step (P a) (f a) by rw [← ha]]
    exact hkeep _ (hp a) m _ (t.finite_toSet.image U) hsub ih _
  have h : ((S ∩ V m) \ ⋃₀ (U '' F)).Infinite := by simpa using hsmall hf.toFinset
  obtain ⟨x, hx, hmiss⟩ := h.nonempty
  exact ⟨x, trivial, hx.2, fun a h ha ↦ hmiss (mem_sUnion.mpr ⟨U a, mem_image_of_mem U h, ha⟩)⟩

/-- A decreasing sequence of sets, each way below its predecessor and meeting
the given set infinitely often, suffices to witness the Pytkeev property. -/
theorem of_wayBelow
    (test : ∀ (S : Set X) (x : X), S.Countable → x ∈ closure S → x ∉ S →
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ V : ℕ → Set X, (∀ m, (S ∩ V m).Infinite) ∧
        WayBelowOpen (V 0) U ∧ ∀ m, WayBelowOpen (V (m + 1)) (V m)) : PytkeevSpace X := by
  constructor
  intro A x hxa hna
  obtain ⟨S, hs, hc, hx⟩ := CountablyTightSpace.out A x hxa
  have h : x ∈ closure {y | Witness S y} := by
    refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
    obtain ⟨V, hv, h0, hw⟩ := test S x hc hx (fun h ↦ hna (hs h)) U hu hxu
    exact witness_of_wayBelow hc hv h0 hw
  obtain ⟨C, hC, hcc, hcl⟩ := CountablyTightSpace.out _ x h
  have : Countable C := hcc
  choose B hb hi hw using fun y : C ↦ (show Witness S y from hC y.property)
  let D := ⋃ y, B y
  have hd : D.Countable := countable_iUnion hb
  have choose_one (U : Set X) (hu : IsOpen U) (hxu : x ∈ U) : ∃ b ∈ D, b ⊆ U := by
    obtain ⟨y, hy, hyc⟩ := mem_closure_iff.mp hcl U hu hxu
    obtain ⟨b, hb, hsub⟩ := hw ⟨y, hyc⟩ U hu hy
    exact ⟨b, mem_iUnion.mpr ⟨_, hb⟩, hsub⟩
  obtain ⟨b, hbd, -⟩ := choose_one univ isOpen_univ (mem_univ x)
  obtain ⟨g, hg⟩ := hd.exists_eq_range ⟨b, hbd⟩
  refine ⟨g, fun n ↦ ?_, fun U hu hxu ↦ ?_⟩
  · obtain ⟨y, hy⟩ := mem_iUnion.mp (show g n ∈ D from hg.symm ▸ mem_range_self n)
    exact ⟨(hi y _ hy).1.trans hs, (hi y _ hy).2⟩
  · obtain ⟨b, hb, hsub⟩ := choose_one U hu hxu
    obtain ⟨n, rfl⟩ := (show b ∈ range g from hg ▸ hb)
    exact ⟨n, hsub⟩

end TopologyByExample.PytkeevSpace

namespace TopologyByExample.PytkeevSpace

variable {X : Type*} [TopologicalSpace X]

private theorem compact_chain [T1Space X] (test : CompactTests.OnOpens X)
    (S : Set X) (x : X) (_ : S.Countable) (hx : x ∈ closure S) (hn : x ∉ S)
    (U : Set X) (hu : IsOpen U) (hxu : x ∈ U) :
    ∃ V : ℕ → Set X, (∀ m, (S ∩ V m).Infinite) ∧ WayBelowOpen (V 0) U ∧
      ∀ m, WayBelowOpen (V (m + 1)) (V m) := by
  have h : ∃ L ⊆ U, IsCompact L ∧ (S ∩ L).Infinite := by
    by_contra! h
    have hc : IsClosed (Uᶜ ∪ S) := by
      refine test U S hu fun L hl hL ↦ ⟨S ∩ L, (h L hl hL).isClosed, ?_⟩
      exact Set.ext fun _ ↦ ⟨fun ha ↦ ⟨ha.1, ha.2, ha.1⟩, fun ha ↦ ⟨ha.1, ha.2.1⟩⟩
    exact hn ((closure_minimal subset_union_right hc hx).resolve_left (not_not.mpr hxu))
  obtain ⟨L, hl, hc, hi⟩ := h
  have hw (B : Set X) (hb : L ⊆ B) : WayBelowOpen L B := by
    refine ⟨hb, fun W ho hcov ↦ ?_⟩
    rw [sUnion_eq_biUnion] at hcov
    obtain ⟨F, hf, hfin, hsub⟩ :=
      hc.elim_finite_subcover_image (c := id) ho (hb.trans hcov)
    exact ⟨F, hf, hfin, by rw [sUnion_eq_biUnion]; exact hsub⟩
  exact ⟨fun _ ↦ L, fun _ ↦ hi, hw U hl, fun _ ↦ hw L subset_rfl⟩

private theorem core_chain [T1Space X] [CoreCompactSpace X]
    (S : Set X) (x : X) (_ : S.Countable) (hx : x ∈ closure S) (hn : x ∉ S)
    (U : Set X) (hu : IsOpen U) (hxu : x ∈ U) :
    ∃ V : ℕ → Set X, (∀ m, (S ∩ V m).Infinite) ∧ WayBelowOpen (V 0) U ∧
      ∀ m, WayBelowOpen (V (m + 1)) (V m) := by
  let N := {O : Set X // IsOpen O ∧ x ∈ O}
  have step (O : N) : ∃ V : N, WayBelowOpen V.val O.val := by
    obtain ⟨V, hv, hxv, hw⟩ :=
      CoreCompactSpace.exists_wayBelowOpen _ O.property.1 x O.property.2
    exact ⟨⟨V, hv, hxv⟩, hw⟩
  choose g hg using step
  let V : ℕ → N := Nat.rec ⟨U, hu, hxu⟩ fun _ O ↦ g O
  refine ⟨fun n ↦ (V (n + 1)).val, fun n hfin ↦ ?_, hg (V 0), fun n ↦ hg (V (n + 1))⟩
  have hcl : x ∈ closure (S ∩ (V (n + 1)).val) :=
    ((mem_closure_iff_frequently.mp hx).and_eventually
      (show ∀ᶠ z in 𝓝 x, z ∈ (V (n + 1)).val from
        (V (n + 1)).property.1.mem_nhds (V (n + 1)).property.2)).mem_closure
  exact hn (hfin.isClosed.closure_eq ▸ hcl : x ∈ S ∩ (V (n + 1)).val).1

variable [CountablyTightSpace X]

/-- Compact generation supplies a compact set with infinite trace in each neighbourhood. -/
theorem of_compactlyGenerated_of_local_test [CompactlyGeneratedSpace X] [T1Space X] :
    PytkeevSpace X :=
  of_wayBelow (compact_chain CompactTests.onOpens_of_compactlyGenerated)

/-- The same compact-set test works in compactly coherent KC spaces. -/
theorem of_compactlyCoherent [CompactlyCoherentSpace X] [KCSpace X] :
    PytkeevSpace X := by
  have : T1Space X := ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  exact of_wayBelow (compact_chain CompactTests.onOpens_of_compactlyCoherent)

/-- In a T₁ core-compact space, a decreasing chain of neighbourhoods suffices. -/
theorem of_coreCompact [CoreCompactSpace X] [T1Space X] : PytkeevSpace X :=
  of_wayBelow core_chain

end TopologyByExample.PytkeevSpace

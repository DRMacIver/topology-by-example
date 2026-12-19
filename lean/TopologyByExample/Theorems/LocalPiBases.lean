/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PiBases
import TopologyByExample.Spaces.OmegaOne
import Mathlib.Tactic.TypeStar

/-!
# Local π-bases in core-compact spaces

In a semiregular core-compact space of countable tightness every point has
a countable local π-base. The key step constructs closed sets whose points
eventually avoid more and more members of a long sequence of finite covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountablePiCharacter

open Sapirovskii

variable {X : Type*} [TopologicalSpace X]

/-- Countable tightness lets us combine the local π-bases from a dense set. -/
theorem of_dense [CountablyTightSpace X]
    (hd : Dense {x : X | ∃ B : Set (Set X), IsLocalPiBase x B ∧ B.Countable}) :
    CountablePiCharacter X := by
  constructor
  intro x
  obtain ⟨C, hc, hcount, hcl⟩ := CountablyTightSpace.out _ x (hd x)
  have : Countable C := hcount.to_subtype
  choose B hb hn using fun y : C ↦
    (show ∃ B : Set (Set X), IsLocalPiBase y.val B ∧ B.Countable from hc y.property)
  refine ⟨⋃ y, B y, ⟨?_, ?_⟩, countable_iUnion hn⟩
  · intro b h
    obtain ⟨y, hy⟩ := mem_iUnion.mp h
    exact (hb y).1 b hy
  · intro U hu hx
    obtain ⟨y, hy, hyc⟩ := mem_closure_iff.mp hcl U hu hx
    obtain ⟨b, hb, hs⟩ := (hb ⟨y, hyc⟩).2 U hu hy
    exact ⟨b, mem_iUnion.mpr ⟨_, hb⟩, hs⟩

/-! ### Eventual avoidance of initial segments of finite covers -/

private def Meets (V : ℕ → Set X) (A : OmegaOne → ℕ → Set X) (Z : Set X) : Prop :=
  ∀ (m : ℕ) (F : Set OmegaOne), F.Finite → ∀ f : OmegaOne → ℕ,
    ∃ x ∈ Z, x ∈ V m ∧ ∀ a ∈ F, x ∉ A a (f a)

private theorem meet_all {V : ℕ → Set X} {A : OmegaOne → ℕ → Set X}
    (hw : ∀ m, WayBelowOpen (V (m + 1)) (V m)) (ho : ∀ a i, IsOpen (A a i))
    {Z : Set X} (hz : IsClosed Z) (h : Meets V A Z) (m : ℕ) (f : OmegaOne → ℕ) :
    ∃ x ∈ Z, x ∈ V m ∧ ∀ a, x ∉ A a (f a) := by
  classical
  let U (a : OmegaOne) := A a (f a)
  by_contra! hn
  have hcov : V m ⊆ ⋃₀ insert Zᶜ (range U) := by
    intro x hx
    apply mem_sUnion.mpr
    by_cases hzx : x ∈ Z
    · obtain ⟨a, ha⟩ := hn x hzx hx
      exact ⟨U a, mem_insert_of_mem _ (mem_range_self a), ha⟩
    exact ⟨_, mem_insert _ _, hzx⟩
  obtain ⟨D, hd, hfin, hsub⟩ := (hw m).2 _ (by
    rintro _ (rfl | ⟨a, rfl⟩)
    · exact hz.isOpen_compl
    exact ho _ _) hcov
  obtain ⟨F, -, hf, he⟩ := (hfin.inter_of_left (range U)).exists_subset_finite_image_eq
    (show D ∩ range U ⊆ U '' univ by rw [image_univ]; exact inter_subset_right)
  obtain ⟨x, hxz, hxv, hx⟩ := h (m + 1) F hf f
  obtain ⟨u, hud, hxu⟩ := mem_sUnion.mp (hsub hxv)
  rcases hd hud with rfl | hur
  · exact hxu hxz
  have hu : u ∈ U '' F := he.symm ▸ (show u ∈ D ∩ range U from ⟨hud, hur⟩)
  obtain ⟨a, ha, rfl⟩ := hu
  exact hx a ha hxu

private theorem closed_eventually [CountablyTightSpace X] (U : OmegaOne → Set X)
    (ho : ∀ a, IsOpen (U a)) :
    IsClosed {x : X | ∃ b : OmegaOne, ∀ a > b, x ∉ U a} := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨C, hc, hcnt, hcl⟩ := CountablyTightSpace.out _ x hx
  choose b hb using fun y : C ↦
    (show ∃ b : OmegaOne, ∀ a > b, y.val ∉ U a from hc y.property)
  have : Countable C := hcnt.to_subtype
  obtain ⟨c, hbc⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  refine ⟨c, fun a ha hxa ↦ ?_⟩
  obtain ⟨y, hy, hyc⟩ := mem_closure_iff.mp hcl _ (ho a) hxa
  exact hb ⟨y, hyc⟩ a (lt_of_le_of_lt (hbc (mem_range_self _)) ha) hy

private theorem no_covers [CountablyTightSpace X] {V : ℕ → Set X}
    {A : OmegaOne → ℕ → Set X} (hw : ∀ m, WayBelowOpen (V (m + 1)) (V m))
    (ho : ∀ a i, IsOpen (A a i))
    (hcov : ∀ a, ∃ n : ℕ, ∀ x ∈ V 0, ∃ i < n, x ∈ A a i)
    (h : Meets V A univ) : False := by
  classical
  have step (n : ℕ) : ∃ Z : Set X, IsClosed Z ∧ Meets V A Z ∧
      ∀ x ∈ Z, ∃ b : OmegaOne, ∀ a > b, ∀ i < n, x ∉ A a i := by
    induction n with
    | zero =>
      exact ⟨univ, isClosed_univ, h, fun _ _ ↦ ⟨⊥, fun _ _ _ hi ↦ (Nat.not_lt_zero _ hi).elim⟩⟩
    | succ n ih =>
      obtain ⟨Z, hz, hm, he⟩ := ih
      refine ⟨_, hz.inter (closed_eventually (fun a ↦ A a n) (fun a ↦ ho a n)), ?_, ?_⟩
      · intro m F hf f
        let g (a : OmegaOne) := if a ∈ F then f a else n
        obtain ⟨x, hxz, hxv, hx⟩ := meet_all hw ho hz hm m g
        obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hf.countable
        refine ⟨x, ⟨hxz, b, ?_⟩, hxv, ?_⟩
        · intro a ha
          have hn : a ∉ F := fun h ↦ ha.not_ge (hb h)
          simpa [g, hn] using hx a
        · intro a ha
          simpa [g, ha] using hx a
      · rintro x ⟨hx, c, hc⟩
        obtain ⟨b, hb⟩ := he x hx
        refine ⟨max b c, fun a ha i hi ↦ ?_⟩
        rcases (Nat.le_of_lt_succ hi).lt_or_eq with hlt | rfl
        · exact hb a (max_lt_iff.mp ha).1 i hlt
        exact hc a (max_lt_iff.mp ha).2
  have miss (n : ℕ) : ∃ b : OmegaOne, ∀ a > b, ∃ x ∈ V 0, ∀ i < n, x ∉ A a i := by
    obtain ⟨Z, -, hm, he⟩ := step n
    obtain ⟨x, hx, hv, -⟩ := hm 0 ∅ finite_empty (fun _ ↦ 0)
    obtain ⟨b, hb⟩ := he x hx
    exact ⟨b, fun a ha ↦ ⟨x, hv, hb a ha⟩⟩
  choose b hb using miss
  obtain ⟨a, -, ha⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ b
  obtain ⟨n, hn⟩ := hcov a
  obtain ⟨x, hx, hm⟩ := hb n a (ha n)
  obtain ⟨i, hi, hxi⟩ := hn x hx
  exact hm i hi hxi

/-! ### Constructing finite covers from failure of small local π-bases -/

variable [SemiregularSpace X]

private theorem choose_cover {O : Set X}
    (hn : ∀ x ∈ O, ¬ ∃ B : Set (Set X), IsLocalPiBase x B ∧ B.Countable)
    {V : ℕ → Set X} {K : Set X} (hv : ∀ m, IsOpen (V m)) (hne : K.Nonempty)
    (hw : WayBelowOpen K O) (P : Set (Set X)) (hp : P.Countable) :
    ∃ A : ℕ → Set X, (∀ i, IsOpen (A i)) ∧ (∃ n : ℕ, ∀ x ∈ K, ∃ i < n, x ∈ A i) ∧
      ∀ m D, D.Finite → D ⊆ P → ¬ V m ⊆ closure (⋃₀ D) →
        ∀ i, ¬ V m ⊆ closure (⋃₀ insert (A i) D) := by
  classical
  let T := {D : Set (Set X) | D.Finite ∧ D ⊆ P}
  let R (m : ℕ) (D : Set (Set X)) := V m ∩ (closure (⋃₀ D))ᶜ
  have ht : T.Countable := countable_ofPred_finite_subset hp
  have hr (m D) : IsOpen (R m D) := (hv m).inter isClosed_closure.isOpen_compl
  let B := {b ∈ ⋃ m, R m '' T | b.Nonempty}
  have hb : B.Countable := (countable_iUnion fun m ↦ ht.image (R m)).mono
    fun _ h ↦ h.1
  have choose_one (x : O) : ∃ A : Set X, IsOpen A ∧ x.val ∈ A ∧
      ∀ b ∈ B, ¬ b ⊆ closure A := by
    have hbad : ¬ ∀ U : Set X, IsOpen U → x.val ∈ U → ∃ b ∈ B, b ⊆ U := by
      intro hall
      refine hn x x.property ⟨B, ⟨?_, hall⟩, hb⟩
      rintro b ⟨h, hne⟩
      obtain ⟨m, D, -, rfl⟩ := mem_iUnion.mp h
      exact ⟨hr _ _, hne⟩
    push Not at hbad
    obtain ⟨U, hu, hx, hmiss⟩ := hbad
    obtain ⟨A, ha, hx, hs⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open hx hu
    refine ⟨A, SemiregularSpace.isTopologicalBasis.isOpen ha, hx, ?_⟩
    intro b h hsub
    apply hmiss b h
    obtain ⟨m, D, -, rfl⟩ := mem_iUnion.mp h.1
    exact (interior_maximal hsub (hr m D)).trans
      ((show interior (closure A) = A from ha).subset.trans hs)
  choose U hu hx hmiss using choose_one
  obtain ⟨D, hd, hf, hcov⟩ := hw.2 (range U)
    (by rintro _ ⟨x, rfl⟩; exact hu x)
    (fun x hxo ↦ mem_sUnion.mpr ⟨_, mem_range_self ⟨x, hxo⟩, hx ⟨x, hxo⟩⟩)
  obtain ⟨x, hx⟩ := hne
  obtain ⟨u, hud, -⟩ := mem_sUnion.mp (hcov hx)
  obtain ⟨A, hA⟩ := hf.countable.exists_eq_range ⟨u, hud⟩
  have hs (i) : ∃ y : O, U y = A i := hd (hA.symm ▸ mem_range_self i)
  refine ⟨A, ?_, ?_, ?_⟩
  · intro i
    obtain ⟨y, hy⟩ := hs i
    rw [← hy]
    exact hu y
  · obtain ⟨F, -, hF, he⟩ := hf.exists_subset_finite_image_eq
      (show D ⊆ A '' univ by rw [image_univ, hA])
    obtain ⟨n, hn⟩ := hF.bddAbove
    refine ⟨n + 1, fun y hy ↦ ?_⟩
    obtain ⟨u, hud, hyu⟩ := mem_sUnion.mp (hcov hy)
    obtain ⟨i, hi, rfl⟩ := (show u ∈ A '' F from he.symm ▸ hud)
    exact ⟨i, Nat.lt_succ_of_le (hn hi), hyu⟩
  · intro m S hf hsP h i hi
    obtain ⟨y, hy⟩ := hs i
    obtain ⟨z, hz, hz'⟩ := not_subset.mp h
    apply hmiss y (R m S) ⟨mem_iUnion.mpr ⟨m, mem_image_of_mem _ ⟨hf, hsP⟩⟩, z, hz, hz'⟩
    rw [sUnion_insert, closure_union, ← hy] at hi
    exact fun _ ht ↦ (hi ht.1).resolve_right ht.2

private theorem build_covers {O : Set X}
    (hn : ∀ x ∈ O, ¬ ∃ B : Set (Set X), IsLocalPiBase x B ∧ B.Countable)
    {V : ℕ → Set X} (hne : ∀ m, (interior (closure (V m))).Nonempty)
    (hw : WayBelowOpen (V 0) O) :
    ∃ A : OmegaOne → ℕ → Set X, (∀ a i, IsOpen (A a i)) ∧
      (∀ a, ∃ n : ℕ, ∀ x ∈ V 0, ∃ i < n, x ∈ A a i) ∧ Meets V A univ := by
  classical
  let W (m : ℕ) := interior (closure (V m))
  have h0 : (V 0).Nonempty := closure_nonempty_iff.mp ((hne 0).mono interior_subset)
  choose! step ho hcov hstep using choose_cover (V := W) hn (fun _ ↦ isOpen_interior) h0 hw
  let A : OmegaOne → ℕ → Set X := (wellFounded_lt (α := OmegaOne)).fix
    (fun a rec ↦ step (⋃ b : Iio a, range (rec b b.property)))
  let P (a : OmegaOne) := ⋃ b : Iio a, range (A b)
  have ha (a : OmegaOne) : A a = step (P a) := WellFounded.fix_eq _ _ _
  have hp (a) : (P a).Countable := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact countable_iUnion fun b ↦ countable_range _
  refine ⟨A, fun a ↦ ha a ▸ ho _ (hp a), fun a ↦ ha a ▸ hcov _ (hp a), ?_⟩
  intro m F hf f
  let U (a : OmegaOne) := A a (f a)
  have hsmall (s : Finset OmegaOne) : ¬ W m ⊆ closure (⋃₀ (U '' (s : Set OmegaOne))) := by
    refine s.induction_on_max (by simpa using (hne m).ne_empty) ?_
    intro a t ht ih
    have hsub : U '' (t : Set OmegaOne) ⊆ P a := by
      rintro _ ⟨b, hb, rfl⟩
      exact mem_iUnion.mpr ⟨⟨b, ht b hb⟩, mem_range_self _⟩
    rw [Finset.coe_insert, image_insert_eq, show U a = step (P a) (f a) by rw [← ha]]
    exact hstep _ (hp a) m _ (t.finite_toSet.image U) hsub ih _
  have h : ¬ V m ⊆ closure (⋃₀ (U '' F)) := by
    intro h
    have hs : ¬ W m ⊆ closure (⋃₀ (U '' F)) := by simpa using hsmall hf.toFinset
    exact hs (interior_subset.trans (closure_minimal h isClosed_closure))
  obtain ⟨x, hx, hmiss⟩ := not_subset.mp h
  exact ⟨x, trivial, hx, fun a h ha ↦ hmiss
    (subset_closure (mem_sUnion.mpr ⟨U a, mem_image_of_mem U h, ha⟩))⟩

variable [CountablyTightSpace X]

/-- A decreasing sequence of somewhere dense sets, each way below its predecessor,
yields a point with a countable local π-base in the original region. -/
theorem exists_of_wayBelow {O : Set X} {V : ℕ → Set X}
    (hne : ∀ m, (interior (closure (V m))).Nonempty) (h0 : WayBelowOpen (V 0) O)
    (hw : ∀ m, WayBelowOpen (V (m + 1)) (V m)) :
    ∃ x ∈ O, ∃ B : Set (Set X), IsLocalPiBase x B ∧ B.Countable := by
  by_contra hn
  obtain ⟨A, ha, hc, hm⟩ := build_covers (O := O) (fun y hy h ↦ hn ⟨y, hy, h⟩) hne h0
  exact no_covers hw ha hc hm

variable [CoreCompactSpace X]

/-- Countable local π-bases occur in every nonempty open set. -/
theorem dense_of_coreCompact :
    Dense {x : X | ∃ B : Set (Set X), IsLocalPiBase x B ∧ B.Countable} := by
  classical
  refine dense_iff_inter_open.mpr fun O ho hne ↦ ?_
  obtain ⟨x, hx⟩ := hne
  let T := {U : Set X // IsOpen U ∧ x ∈ U}
  have smaller (U : T) : ∃ V : T, WayBelowOpen V.val U.val := by
    obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ U.property.1 x U.property.2
    exact ⟨⟨V, hv, hxv⟩, hw⟩
  choose s hs using smaller
  let V (m : ℕ) := (s^[m + 1] (⟨O, ho, hx⟩ : T)).val
  have hv (m : ℕ) : IsOpen (V m) := (s^[m + 1] (⟨O, ho, hx⟩ : T)).property.1
  have hne (m : ℕ) : (V m).Nonempty := ⟨x, (s^[m + 1] (⟨O, ho, hx⟩ : T)).property.2⟩
  have hw (m : ℕ) : WayBelowOpen (V (m + 1)) (V m) := by
    unfold V
    rw [Function.iterate_succ_apply']
    exact hs _
  obtain ⟨y, hy, h⟩ := exists_of_wayBelow (V := V)
    (fun m ↦ (hne m).mono (interior_maximal subset_closure (hv m))) (hs ⟨O, ho, hx⟩) hw
  exact ⟨y, hy, h⟩

/-- In semiregular core-compact spaces countable tightness gives countable π-character. -/
theorem of_coreCompact : CountablePiCharacter X :=
  of_dense dense_of_coreCompact

end TopologyByExample.CountablePiCharacter

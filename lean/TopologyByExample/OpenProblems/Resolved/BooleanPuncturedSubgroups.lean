/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Opit2Ch01To17
import all TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart04
import Mathlib.Combinatorics.Hindman
import Mathlib.Topology.Algebra.Semigroup

/-!
# A Boolean group with a maximal punctured neighbourhood filter under CH

We use the admissible subgroup bases of the Malykhin construction. At each stage an
idempotent ultrafilter concentrating on the punctured basic subgroups chooses a colour.
Enlarge a finite subgroup by one coset at a time, keeping every nonidentity element in
this colour. Requiring the new representative to belong to progressively smaller basic
subgroups makes the union compatible with the old base. Under CH we can do this for every
two-colouring. Translations then imply that every dense set is open.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Cardinal Function Topology
open TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave8B

namespace TopologyByExample.OpenProblems.Resolved.BooleanPuncturedSubgroups

attribute [local instance] Ultrafilter.mul Ultrafilter.semigroup

private abbrev G := MalykhinG

/-- Idempotence on the filter of punctured neighbourhoods. -/
private theorem get_idem (D : ℕ → Subgroup G) (hd : Antitone D)
    (hi : ∀ n, (D n : Set G).Infinite) (ht : ∀ n, ∃ m, D m ≤ tailSubgroup n) :
    ∃ u : Ultrafilter G, u * u = u ∧ ∀ n, ∀ᶠ x in u, x ∈ D n ∧ x ≠ 1 := by
  let B (n : ℕ) := {u : Ultrafilter G | ∀ᶠ x in u, x ∈ D n ∧ x ≠ 1}
  have hc (n) : IsClosed (B n) := ultrafilter_isClosed_basic _
  have hn : (⋂ n, B n).Nonempty := by
    apply IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    · intro n u hu
      filter_upwards [hu] with x hx using ⟨hd (Nat.le_succ n) hx.1, hx.2⟩
    · intro n
      obtain ⟨x, hx, he⟩ := ((hi n).sdiff (finite_singleton (1 : G))).nonempty
      exact ⟨pure x, mem_pure.mpr ⟨hx, he⟩⟩
    · exact (hc 0).isCompact
    · exact hc
  have mul : ∀ u ∈ ⋂ n, B n, ∀ v ∈ ⋂ n, B n, u * v ∈ ⋂ n, B n := by
    intro u hu v hv
    refine mem_iInter.mpr fun n ↦ ?_
    change ∀ᶠ x in u, ∀ᶠ y in v, x * y ∈ D n ∧ x * y ≠ 1
    filter_upwards [mem_iInter.mp hu n] with x hx
    obtain ⟨k, hk⟩ := Finset.ne_empty_iff_nonempty.mp
      (show x.s ≠ ∅ from fun e ↦ hx.2 (malykhinG_ext e))
    obtain ⟨m, hm⟩ := ht (k + 1)
    filter_upwards [mem_iInter.mp hv n, mem_iInter.mp hv m] with y hy hy'
    refine ⟨(D n).mul_mem hx.1 hy.1, fun e ↦ ?_⟩
    have eq := mul_left_cancel (e.trans (malykhinG_mul_self x).symm)
    exact hm hy'.1 k (Nat.lt_succ_self _) (eq.symm ▸ hk)
  obtain ⟨u, hu, he⟩ := exists_idempotent_in_compact_subsemigroup
    Ultrafilter.continuous_mul_left _ hn (isClosed_iInter hc).isCompact mul
  exact ⟨u, he, mem_iInter.mp hu⟩

/-- A finite subgroup can be doubled inside the chosen colour. -/
private theorem build (D : ℕ → Subgroup G) (u : Ultrafilter G) (he : u * u = u)
    (hd : ∀ n, ∀ᶠ x in u, x ∈ D n ∧ x ≠ 1) (A : Set G) (ha : A ∈ u) (hn : 1 ∉ A) :
    ∃ H : Subgroup G, (∀ x ∈ H, x ≠ 1 → x ∈ A) ∧
      ∃ f : ℕ → G, Injective f ∧ ∀ n, f n ∈ H ∧ f n ∈ D n := by
  classical
  let Good (B : Set G) := B.Finite ∧ (1 : G) ∈ B ∧ (∀ x ∈ B, ∀ y ∈ B, x * y ∈ B) ∧
    (∀ x ∈ B, x ≠ 1 → x ∈ A) ∧ ∀ x ∈ B, ∀ᶠ y in u, x * y ∈ A
  have step (B : {B // Good B}) (n : ℕ) :
      ∃ C : {B // Good B}, B.val ⊆ C.val ∧ ∃ x ∈ D n, x ∈ C.val ∧ x ∉ B.val := by
    obtain ⟨hf, ho, hm, hc, hr⟩ := B.property
    have huge : ∀ᶠ z in u, ∀ x ∈ B.val, x * z ∈ A ∧ ∀ᶠ y in u, x * z * y ∈ A := by
      refine hf.eventually_all.mpr fun x hx ↦ (hr x hx).and ?_
      simp only [mul_assoc]
      apply (Ultrafilter.eventually_mul u u (fun a ↦ x * a ∈ A)).mp
      rw [he]
      exact hr x hx
    obtain ⟨z, hz, hz'⟩ := ((hd n).and huge).exists
    let C := B.val ∪ (fun x ↦ x * z) '' B.val
    have hC : Good C := by
      refine ⟨hf.union (hf.image _), Or.inl ho, ?_, ?_, ?_⟩
      · rintro _ (hx | ⟨x, hx, rfl⟩) _ (hy | ⟨y, hy, rfl⟩)
        · exact Or.inl (hm _ hx _ hy)
        · exact Or.inr ⟨_, hm _ hx _ hy, mul_assoc _ _ _⟩
        · exact Or.inr ⟨_, hm _ hx _ hy, mul_right_comm _ _ _⟩
        · rw [mul_mul_mul_comm, malykhinG_mul_self, mul_one]
          exact Or.inl (hm _ hx _ hy)
      · rintro _ (hx | ⟨x, hx, rfl⟩) hne
        · exact hc _ hx hne
        · exact (hz' x hx).1
      · rintro _ (hx | ⟨x, hx, rfl⟩)
        · exact hr _ hx
        · exact (hz' x hx).2
    exact ⟨⟨C, hC⟩, subset_union_left, z, hz.1, Or.inr ⟨1, ho, one_mul _⟩,
      fun h ↦ hn ((malykhinG_mul_self z) ▸ (hz' z h).1)⟩
  have base : Good {1} := by
    simp only [Good, finite_singleton, mem_singleton_iff, forall_eq, one_mul]
    exact ⟨trivial, trivial, trivial, fun h ↦ (h rfl).elim, ha⟩
  let b : ℕ → {B // Good B} := Nat.rec ⟨_, base⟩ (fun n t ↦ (step t n).choose)
  have mono : Monotone (fun n ↦ (b n).val) :=
    monotone_nat_of_le_succ fun n ↦ (step (b n) n).choose_spec.1
  have next (n) : ∃ x ∈ D n, x ∈ (b (n + 1)).val ∧ x ∉ (b n).val :=
    (step (b n) n).choose_spec.2
  choose f hf hmem hout using next
  let H : Subgroup G := {
    carrier := ⋃ n, (b n).val
    one_mem' := mem_iUnion.mpr ⟨0, (b 0).property.2.1⟩
    inv_mem' := fun h ↦ h
    mul_mem' := by
      intro x y hx hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      obtain ⟨j, hj⟩ := mem_iUnion.mp hy
      exact mem_iUnion.mpr ⟨max i j, (b _).property.2.2.1 _
        (mono (le_max_left i j) hi) _ (mono (le_max_right i j) hj)⟩ }
  refine ⟨H, ?_, f, ?_, fun n ↦ ⟨mem_iUnion.mpr ⟨n + 1, hmem n⟩, hf n⟩⟩
  · intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact (b i).property.2.2.2.1 _ hi
  · have sep (i j : ℕ) (h : i < j) : f i ≠ f j :=
      fun e ↦ hout j (e ▸ mono h (hmem i))
    exact fun i j e ↦ le_antisymm (le_of_not_gt fun h ↦ sep _ _ h e.symm)
      (le_of_not_gt fun h ↦ sep _ _ h e)

/-- Decide one subset while retaining infinite intersections with the previous basic subgroups. -/
private theorem extend (s : MalykhinStage) (A : Set G) :
    ∃ t : MalykhinStage, s.val ⊆ t.val ∧ ∃ H ∈ t.val,
      (∀ x ∈ H, x ≠ 1 → x ∈ A) ∨ (∀ x ∈ H, x ≠ 1 → x ∉ A) := by
  classical
  obtain ⟨D, hd, hm, hc⟩ := exists_decreasing_subgroup_base s.property.1 s.property.2
  obtain ⟨u, hu, hub⟩ := get_idem D (fun i j h ↦ hm i j h)
    (fun i ↦ s.property.2.2 _ (hd i)) (fun i ↦
      hc _ (mem_finInterSubgroups_self (s.property.2.1 i)))
  obtain ⟨C, hC, hcolor⟩ : ∃ C ∈ u, C = A ∨ C = Aᶜ := by
    rcases Ultrafilter.mem_or_compl_mem u A with h | h
    · exact ⟨A, h, Or.inl rfl⟩
    · exact ⟨Aᶜ, h, Or.inr rfl⟩
  have hx : ∀ᶠ x in u, x ≠ (1 : G) := (hub 0).mono fun _ h ↦ h.2
  obtain ⟨H, hH, f, hf, hmem⟩ := build D u hu hub (C \ {1}) (inter_mem hC hx)
    (fun h ↦ h.2 rfl)
  have hadm : IsAdmissible (insert H s.val) := by
    refine ⟨fun n ↦ Or.inr (s.property.2.1 n), ?_⟩
    rintro _ ⟨F, hF, rfl⟩
    have sub : (↑(F.erase H) : Set _) ⊆ s.val := by
      intro L hL
      obtain ⟨hne, hm⟩ := Finset.mem_erase.mp hL
      exact (mem_insert_iff.mp (hF hm)).resolve_left hne
    obtain ⟨n, hn⟩ := hc _ ⟨F.erase H, sub, rfl⟩
    have hinf : (range (fun m ↦ f (n + m))).Infinite :=
      infinite_range_of_injective fun _ _ h ↦ Nat.add_left_cancel (hf h)
    refine hinf.mono ?_
    rintro _ ⟨m, rfl⟩
    simp only [SetLike.mem_coe, Subgroup.mem_iInf]
    intro K hk
    by_cases he : K = H
    · exact he.symm ▸ (hmem _).1
    · have hh := hn (hm n (n + m) (Nat.le_add_right _ _) (hmem _).2)
      exact Subgroup.mem_iInf.mp (Subgroup.mem_iInf.mp hh K) (Finset.mem_erase.mpr ⟨he, hk⟩)
  refine ⟨⟨_, s.property.1.insert H, hadm⟩, subset_insert _ _, H, mem_insert _ _, ?_⟩
  have ha : ∀ x ∈ H, x ≠ 1 → x ∈ C := fun x h k ↦ (hH x h k).1
  rcases hcolor with rfl | rfl
  · exact Or.inl ha
  · exact Or.inr ha

private abbrev Index := TopologyByExample.OmegaOne

/-- Every finite subset of a union of increasing stages lies in one stage. -/
private theorem bounded (b : Index → MalykhinStage) (h : Monotone (fun i ↦ (b i).val))
    {S : Set (Subgroup G)} (hs : S.Finite) (hu : S ⊆ ⋃ i, (b i).val) :
    ∃ i, S ⊆ (b i).val := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨TopologyByExample.OmegaOne.mk ⟨0, Ordinal.omega_pos 1⟩, empty_subset _⟩
  | @insert a S ha hs ih =>
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hu (mem_insert a S))
    obtain ⟨j, hj⟩ := ih ((subset_insert a S).trans hu)
    exact ⟨max i j, insert_subset (h (le_max_left i j) hi) (hj.trans (h (le_max_right i j)))⟩

/-- The CH recursion decides each subset in turn. -/
private theorem family (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ F : Set (Subgroup G), IsAdmissible F ∧ ∀ A : Set G, ∃ H ∈ F,
      (∀ x ∈ H, x ≠ 1 → x ∈ A) ∨ (∀ x ∈ H, x ≠ 1 → x ∉ A) := by
  classical
  have card : #(Set G) ≤ #Index := by
    rw [mk_set, mk_omegaOne, ← ch, ← two_power_aleph0]
    exact power_le_power_left (by simp) mk_le_aleph0
  obtain ⟨e, he⟩ := exists_surj_of_le card
  let next (i : Index) (p : ∀ j < i, MalykhinStage) : MalykhinStage :=
    if h : ∀ a ha c hc, a ≤ c → (p a ha).val ⊆ (p c hc).val then
      (extend ⟨_, malykhin_prev_ok i p h⟩ (e i)).choose
    else ⟨_, countable_range _, malykhin_base_isAdmissible⟩
  let b : Index → MalykhinStage := WellFoundedLT.fix next
  have spec (i : Index) : (∀ j < i, (b j).val ⊆ (b i).val) ∧
      ∃ H ∈ (b i).val, (∀ x ∈ H, x ≠ 1 → x ∈ e i) ∨ (∀ x ∈ H, x ≠ 1 → x ∉ e i) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      let p : ∀ j < i, MalykhinStage := fun j _ ↦ b j
      have hm : ∀ a ha c hc, a ≤ c → (p a ha).val ⊆ (p c hc).val := by
        intro a ha c hc le
        rcases le.eq_or_lt with rfl | lt
        · exact subset_rfl
        · exact (ih c hc).1 a lt
      have hb : b i = next i p := WellFoundedLT.fix_eq next i
      rw [hb]
      simp only [next, dite_eq_left hm]
      have step := (extend ⟨_, malykhin_prev_ok i p hm⟩ (e i)).choose_spec
      exact ⟨fun j hj H hH ↦ step.1 (Or.inr (mem_iUnion.mpr ⟨⟨j, hj⟩, hH⟩)), step.2⟩
  have mono : Monotone (fun i ↦ (b i).val) := by
    intro i j h
    rcases h.eq_or_lt with rfl | h
    · exact subset_rfl
    · exact (spec j).1 i h
  refine ⟨⋃ i, (b i).val, ⟨?_, ?_⟩, ?_⟩
  · intro n
    obtain ⟨i, _⟩ := he ∅
    exact mem_iUnion.mpr ⟨i, (b i).property.2.1 n⟩
  · rintro _ ⟨F, hF, rfl⟩
    obtain ⟨i, hi⟩ := bounded b mono F.finite_toSet hF
    exact (b i).property.2.2 _ ⟨F, hi, rfl⟩
  · intro A
    obtain ⟨i, rfl⟩ := he A
    obtain ⟨H, hh, hd⟩ := (spec i).2
    exact ⟨H, mem_iUnion.mpr ⟨i, hh⟩, hd⟩

/-- The chosen subgroups make every dense set open. -/
private theorem witness (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ (X : Type) (_ : CommGroup X) (_ : TopologicalSpace X),
      IsTopologicalGroup X ∧ T2Space X ∧ ¬ DiscreteTopology X ∧
      (∀ x : X, x * x = 1) ∧ GeneralAndOrdered.IsDenseInItself X ∧
      RecentProgress2.IsSubmaximalSpace X ∧ ¬ IsResolvableSpace X := by
  obtain ⟨F, hf, decide⟩ := family ch
  let : TopologicalSpace G := subgrpTop F
  have ht : T2Space G := t2Space_subgrpTop hf
  have hc (x : G) : ¬ IsOpen ({x} : Set G) := by
    intro ho
    obtain ⟨K, hk, hs⟩ := isOpen_subgrpTop_iff.mp ho x rfl
    apply hf.2 K hk
    exact (finite_singleton (1 : G)).subset fun y hy ↦
      mul_left_cancel ((mem_singleton_iff.mp (hs y hy)).trans (mul_one x).symm)
  have sub : RecentProgress2.IsSubmaximalSpace G := by
    intro A ha
    apply isOpen_subgrpTop_iff.mpr
    intro x hx
    obtain ⟨H, hh, hs⟩ := decide ((fun z ↦ x * z) ⁻¹' A)
    have hk := mem_finInterSubgroups_self hh
    refine ⟨H, hk, ?_⟩
    rcases hs with hs | hs
    · intro z hz
      by_cases he : z = 1
      · rwa [he, mul_one]
      · exact hs z hz he
    · have ho : IsOpen {z : G | x * z ∈ H} := isOpen_coset_subgrpTop hk x
      have hn : ({z : G | x * z ∈ H} \ {x}).Nonempty := by
        by_contra! hn
        apply hc x
        have he : {z : G | x * z ∈ H} = {x} := by
          apply Subset.antisymm (sdiff_eq_empty.mp hn)
          exact singleton_subset_iff.mpr (show x * x ∈ H by
            rw [malykhinG_mul_self]; exact H.one_mem)
        rwa [← he]
      obtain ⟨z, ⟨hz, hne⟩, hza⟩ := dense_iff_inter_open.mp ha _
        (ho.sdiff isClosed_singleton) hn
      have he : x * (x * z) = z := by rw [← mul_assoc, malykhinG_mul_self, one_mul]
      have hz1 : x * z ≠ 1 := fun h ↦ hne (he.symm.trans (by rw [h, mul_one]))
      exact (hs _ hz hz1 (show x * (x * z) ∈ A by rwa [he])).elim
  refine ⟨G, inferInstance, subgrpTop F, isTopologicalGroup_subgrpTop F, ht,
    not_discrete_subgrpTop hf, malykhinG_mul_self, hc, sub, ?_⟩
  rintro ⟨A, B, ha, hb, hd⟩
  obtain ⟨x, hxa, hxb⟩ := dense_iff_inter_open.mp hb A (sub A ha) ha.nonempty
  exact disjoint_left.mp hd hxa hxb

/-- A countable Boolean example gives the positive side of TBE-OP-0902. -/
public theorem op0902 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    TopologicalGroups.ZelenyukIrresolvableBooleanGroupZFC := by
  obtain ⟨X, g, t, ht, hh, hn, he, _, _, hr⟩ := witness ch
  exact ⟨X, g, t, ht, hh, hn, he, hr⟩

/-- The Boolean example is a crowded irresolvable group for TBE-OP-0299. -/
public theorem op0299 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    GeneralAndOrdered.PavlovIrresolvableTopologicalGroupZfc := by
  obtain ⟨X, g, t, ht, hh, _, _, hc, _, hr⟩ := witness ch
  exact ⟨X, g.toGroup, t, ht, hh, hc, hr⟩

/-- Every dense subset is open, as required for TBE-OP-0684. -/
public theorem op0684 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    RecentProgress2.ArhangelskiiZfcNondiscreteSubmaximalGroup := by
  obtain ⟨X, g, t, ht, hh, hn, _, _, hs, _⟩ := witness ch
  exact ⟨X, g.toGroup, t, ht, hh, hn, hs⟩

/-- Every subset of a nowhere dense set has dense complement, giving TBE-OP-0807. -/
public theorem op0807 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    Opit2Ch01To17.PavlovZfcNodecTopologicalGroup := by
  obtain ⟨X, g, t, ht, hh, _, _, hc, hs, _⟩ := witness ch
  refine ⟨X, g.toGroup, t, ht, hh, hc, fun A ha ↦ ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ⟨(A \ {x})ᶜ, hs _ ?_, ?_⟩
  · apply interior_eq_empty_iff_dense_compl.mp
    exact subset_empty_iff.mp ((interior_mono (sdiff_subset.trans subset_closure)).trans ha.le)
  · ext y
    by_cases h : y = x <;> simp [h, hx]

end TopologyByExample.OpenProblems.Resolved.BooleanPuncturedSubgroups

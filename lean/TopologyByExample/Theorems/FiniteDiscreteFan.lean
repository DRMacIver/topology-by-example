/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
import TopologyByExample.Operators.PairSelection

/-!
# Strong fan tightness in spaces with only finite discrete subspaces

The limits of partial choices accumulate at the given point. Otherwise
one can successively avoid earlier closures and thin the choices to an
infinite discrete set. Countable tightness then lets us combine countably
many partial choices into one complete choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.NoInfiniteDiscreteSubspace

variable {X : Type*} [TopologicalSpace X]

private def limits (A : ℕ → Set X) : Set X :=
  {y | ∃ (u : ℕ → X) (I : Set ℕ), (∀ n, u n ∈ A n) ∧ I.Infinite ∧
    ∀ V : Set X, IsOpen V → y ∈ V → {n ∈ I | u n ∉ V}.Finite}

/-- If the limits miss a neighbourhood, make a left-separated choice
missing them. -/
private theorem avoiding_choice {A : ℕ → Set X} {x : X} (ha : ∀ n, x ∈ closure (A n))
    (hp : ∀ n, ∀ y ∈ A n, x ∉ closure {y}) (hx : x ∉ closure (limits A)) :
    ∃ u : ℕ → X, (∀ n, u n ∈ A n) ∧ (∀ n, u n ∉ limits A) ∧
      ∀ n m, n < m → u m ∉ closure {u n} := by
  have step (n : ℕ) (g : ∀ i, i < n → A i) :
      ∃ y : A n, y.val ∉ closure (limits A) ∧
        ∀ i (h : i < n), y.val ∉ closure {(g i h).val} := by
    let V (i : Fin n) := (closure {(g i i.isLt).val})ᶜ
    have hv : IsOpen (⋂ i, V i) := isOpen_iInter_of_finite fun _ ↦ isClosed_closure.isOpen_compl
    obtain ⟨y, ⟨hy, hV⟩, hm⟩ := mem_closure_iff.mp (ha n) _
      (isClosed_closure.isOpen_compl.inter hv)
      ⟨hx, mem_iInter.mpr fun i ↦ hp i _ (g i i.isLt).property⟩
    exact ⟨⟨y, hm⟩, hy, fun i hi ↦ mem_iInter.mp hV ⟨i, hi⟩⟩
  choose F hf hs using step
  let f (n : ℕ) : A n := Nat.strongRec (motive := fun i ↦ A i) F n
  have he (n : ℕ) : f n = F n fun i _ ↦ f i := Nat.strongRec_eq ..
  refine ⟨fun n ↦ (f n).val, fun n ↦ (f n).property, fun n ↦ ?_, fun n m h ↦ ?_⟩
  · change (f n).val ∉ limits A
    rw [he n]
    exact fun hy ↦ hf _ _ (subset_closure hy)
  change (f m).val ∉ closure {(f n).val}
  rw [he m]
  exact hs m (fun i _ ↦ f i) n h

/-- Every partial-choice limit can be avoided by each chosen point only if
one can extract an infinite discrete subspace. -/
private theorem closure_limits [h : NoInfiniteDiscreteSubspace X] {A : ℕ → Set X} {x : X}
    (ha : ∀ n, x ∈ closure (A n)) (hp : ∀ n, ∀ y ∈ A n, x ∉ closure {y}) :
    x ∈ closure (limits A) := by
  by_contra hx
  obtain ⟨u, hu, hn, hs⟩ := avoiding_choice ha hp hx
  let L := {I : Set ℕ // I.Infinite}
  have step (I : L) : ∃ k ∈ I.val, ∃ V : Set X, IsOpen V ∧ u k ∈ V ∧
      {m ∈ I.val | k < m ∧ u m ∉ V}.Infinite := by
    obtain ⟨k, hk⟩ := I.property.nonempty
    refine ⟨k, hk, ?_⟩
    by_contra! he
    apply hn k
    refine ⟨u, I.val, hu, I.property, fun V hv hV ↦ ?_⟩
    refine ((finite_Iic k).union (he V hv hV)).subset fun m hm ↦ ?_
    exact or_iff_not_imp_left.mpr fun h ↦ ⟨hm.1, lt_of_not_ge h, hm.2⟩
  choose k hk V hv hm he using step
  let next : L → L := fun I ↦ ⟨_, he I⟩
  let S : ℕ → L := Nat.rec ⟨univ, infinite_univ⟩ fun _ I ↦ next I
  have hant : Antitone (fun n ↦ (S n).val) :=
    antitone_nat_of_succ_le fun _ _ hz ↦ hz.1
  let f : ℕ → X := fun i ↦ u (k (S i))
  have hf {i j : ℕ} (hij : i < j) : k (S i) < k (S j) ∧ f j ∉ V (S i) := by
    have hh : k (S j) ∈ (S (i + 1)).val := hant hij (hk (S j))
    exact hh.2
  have hd {i j : ℕ} (hij : i < j) : f i ≠ f j := fun h' ↦
    (hf hij).2 (show f j ∈ V (S i) from h' ▸ (show f i ∈ V (S i) from hm (S i)))
  have hi : Injective f := fun _ _ he ↦ le_antisymm
    (le_of_not_gt fun h ↦ hd h he.symm) (le_of_not_gt fun h ↦ hd h he)
  refine infinite_range_of_injective hi (h.out _ ?_)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  let W (i : ℕ) : Set X := (closure {f i})ᶜ
  have ho := (hv (S n)).inter ((finite_Iio n).isOpen_biInter
    (f := W) (fun i _ ↦ isClosed_closure.isOpen_compl))
  refine ⟨_, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ?_)⟩
  · rintro _ ⟨⟨hy, hy'⟩, i, rfl⟩
    rcases lt_trichotomy i n with hl | rfl | hg
    · exact (mem_iInter₂.mp hy' i hl (subset_closure (mem_singleton _))).elim
    · rfl
    exact ((hf hg).2 hy).elim
  exact ⟨⟨hm (S n), mem_iInter₂.mpr fun _ hi ↦ hs _ _ (hf hi).1⟩, mem_range_self n⟩

/-- Allocate disjoint infinite sets of indices to countably many limits. -/
private theorem combine [t : CountablyTightSpace X] {A : ℕ → Set X} {x : X}
    {b : ℕ → X} (hb : ∀ n, b n ∈ A n) (hx : x ∈ closure (limits A)) :
    ∃ g : ℕ → X, (∀ n, g n ∈ A n) ∧ x ∈ closure (range g) := by
  obtain ⟨C, hc, hcnt, hcl⟩ := t.out _ _ hx
  have : Countable C := hcnt.to_subtype
  choose u I hu hi hlim using fun y : C ↦ hc y.property
  obtain ⟨p, hp, hm⟩ := exists_injective_mem_of_infinite (A := fun i : C × ℕ ↦ I i.1)
    fun i ↦ hi i.1
  let f (i : C × ℕ) := u i.1 (p i)
  let g := Function.extend p f b
  have he (i : C × ℕ) : g (p i) = f i := hp.extend_apply _ _ _
  refine ⟨g, ?_, closure_minimal (fun y hy ↦ ?_) isClosed_closure hcl⟩
  · intro n
    by_cases h : ∃ i, p i = n
    · obtain ⟨i, rfl⟩ := h
      rw [he]
      exact hu i.1 _
    rw [show g n = b n from Function.extend_apply' _ _ _ h]
    exact hb n
  let z : C := ⟨y, hy⟩
  refine mem_closure_iff.mpr fun V hv hyV ↦ ?_
  have hpi : Injective (fun i : ℕ ↦ p (z, i)) := fun _ _ h ↦ congrArg Prod.snd (hp h)
  obtain ⟨k, hk⟩ := ((hlim z V hv hyV).preimage hpi.injOn).exists_notMem
  refine ⟨g (p (z, k)), ?_, mem_range_self _⟩
  rw [he]
  exact by_contra fun h ↦ hk ⟨hm (z, k), h⟩

/-- Countable tightness implies countable strong fan tightness in any space
whose discrete subspaces are finite. -/
theorem strongFan [NoInfiniteDiscreteSubspace X] [CountablyTightSpace X] :
    FanTightness .one X := by
  constructor
  intro x A ha
  choose b _ hb using fun n ↦ mem_closure_iff.mp (ha n) _ isOpen_univ (mem_univ _)
  have h : ∃ g : ℕ → X, (∀ n, g n ∈ A n) ∧ x ∈ closure (range g) := by
    by_cases hp : ∀ n, ∀ y ∈ A n, x ∉ closure {y}
    · exact combine hb (closure_limits ha hp)
    push Not at hp
    obtain ⟨k, y, hy, hx⟩ := hp
    refine ⟨update b k y, fun n ↦ ?_, closure_mono (singleton_subset_iff.mpr ?_) hx⟩
    · by_cases he : n = k
      · subst n
        simpa using hy
      simpa [he] using hb n
    exact ⟨k, update_self _ _ _⟩
  obtain ⟨g, hg, hx⟩ := h
  refine ⟨fun n ↦ {g n}, fun n ↦ singleton_subset_iff.mpr (hg n),
    fun n ↦ CoverGames.Size.allows_singleton _ _, closure_mono ?_ hx⟩
  rintro _ ⟨n, rfl⟩
  exact mem_iUnion.mpr ⟨n, rfl⟩

end TopologyByExample.NoInfiniteDiscreteSubspace

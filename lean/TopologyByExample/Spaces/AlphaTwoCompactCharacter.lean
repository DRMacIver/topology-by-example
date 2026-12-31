/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactBasic
import TopologyByExample.Spaces.AlphaTwoGroupPick

/-!
# Characters preventing uncontrolled convergence

Continuous approximations stabilise on the prescribed sets and on the
marked points. A pointwise ultrafilter limit supplies the character on
the rest of the uncountable cube.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large)


/-- The character vanishes with finitely many exceptions. -/
def Null (c : Char) (P : Set K) : Prop := {x ∈ P | c x ≠ 0}.Finite

/-- Each prescribed set converges under all continuous characters. -/
def Admissible (A : Set (Set K)) : Prop :=
  ∀ P ∈ A, ∀ c : Char, Continuous c → Null c P

theorem null_of_tendsto {I : Type} {x : I → K} {S : Set I}
    {c : Char}
    (hc : Tendsto (c ∘ x) (cofinite ⊓ 𝓟 S) (𝓝 0)) : Null c (x '' S) := by
  have h0 : {(0 : F)} ∈ 𝓝 (0 : F) := by rw [nhds_discrete]; exact mem_pure.mpr rfl
  have hm : (c ∘ x) ⁻¹' {0} ∈ cofinite ⊓ 𝓟 S := hc h0
  refine ((mem_cofinite.mp (mem_inf_principal.mp hm)).image x).subset ?_
  rintro _ ⟨⟨i, hi, rfl⟩, he⟩
  exact ⟨i, fun h ↦ he (h hi), rfl⟩

theorem null_range {x : ℕ → K} {c : Char}
    (hc : Tendsto (c ∘ x) atTop (𝓝 0)) : Null c (range x) := by
  rw [← Nat.cofinite_eq_atTop] at hc
  rw [← image_univ]
  exact null_of_tendsto (by simpa using hc)

theorem Null.tendsto {I : Type} {l : Filter I} {x : I → K} {P : Set K} {c : Char}
    (h : Null c P) (hx : Tendsto x l (𝓝 0)) (hp : ∀ᶠ i in l, x i ∈ P) :
    Tendsto (c ∘ x) l (𝓝 0) := by
  have ho : IsOpen {y ∈ P | c y ≠ 0}ᶜ := Set.Finite.isClosed h |>.isOpen_compl
  have hm := ho.mem_nhds (show (0 : K) ∈ _ from fun h ↦ h.2 (map_zero _))
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [hp, hx.eventually hm] with i hi he
  exact (show c (x i) = 0 from by_contra fun hn ↦ he ⟨hi, hn⟩).symm

theorem rows_admissible : Admissible (range row) := by
  rintro _ ⟨n, rfl⟩ c hc
  have hi : Injective (fun m : ℕ ↦ (n, m)) := fun _ _ h ↦ (Prod.mk.inj h).2
  apply null_range
  rw [← Nat.cofinite_eq_atTop]
  exact ((hc.tendsto' 0 0 (map_zero _)).comp null_units).comp hi.tendsto_cofinite

private theorem limit_char (c : ℕ → Char) :
    ∃ d : Char, ∀ x, ∀ᶠ n in (reserve : Filter ℕ), c n x = d x := by
  have hb (x) : ∃ b : F, ∀ᶠ n in (reserve : Filter ℕ), c n x = b := by
    rcases reserve.em (fun n ↦ c n x = 0) with h | h
    · exact ⟨0, h⟩
    exact ⟨1, h.mono fun n hn ↦ RamseyGroup.eq_one hn⟩
  choose d hd using hb
  refine ⟨{ toFun := d, map_zero' := ?_, map_add' := ?_ }, hd⟩
  · obtain ⟨n, hn⟩ := (hd 0).exists
    exact hn.symm.trans (map_zero _)
  intro x y
  obtain ⟨n, hxy, hx, hy⟩ := ((hd (x + y)).and ((hd x).and (hd y))).exists
  exact hxy.symm.trans ((map_add _ _ _).trans (congrArg₂ (· + ·) hx hy))

variable {A : Set (Set K)} {T : Set K}

private abbrev Stage := {c : Char // Continuous c} × {E : Set K // E.Finite}

private def Correct (T P : Set K) (s : Stage) (v : K) (t : Stage) : Prop :=
  v ∈ T ∧ v ∉ s.2.val ∧ t.2.val = insert v s.2.val ∧ t.1.val v ≠ 0 ∧
    ∀ x ∈ P ∪ s.2.val, t.1.val x = s.1.val x

private theorem correction (ht : ¬ Controlled A T) {H : Set (Set K)}
    (ha : H ⊆ A) (hh : H.Finite) (s : Stage) :
    ∃ v t, Correct T (⋃₀ H) s v t := by
  have hp : ∃ c : Char, Continuous c ∧ (∀ x ∈ ⋃₀ H ∪ s.2.val, c x = 0) ∧
      ∃ v ∈ T, c v ≠ 0 := by
    by_contra! h
    exact ht ⟨H, ha, hh, _, s.2.property, h⟩
  obtain ⟨c, hc, hk, v, hv, he⟩ := hp
  have hn : v ∉ s.2.val := fun h ↦ he (hk v (Or.inr h))
  let E : {E : Set K // E.Finite} := ⟨insert v s.2.val, s.2.property.insert _⟩
  by_cases hz : s.1.val v = 0
  · refine ⟨v, (⟨s.1.val - c, s.1.property.sub hc⟩, E), hv, hn, rfl, ?_, ?_⟩
    · exact sub_ne_zero.mpr fun h ↦ he (h.symm.trans hz)
    intro x hx
    exact (show s.1.val x - c x = s.1.val x by rw [hk x hx, sub_zero])
  exact ⟨v, (s.1, E), hv, hn, rfl, hz, fun _ _ ↦ rfl⟩

/-- Force failure of convergence of countably many uncontrolled sets while
respecting the countable list of prescribed null sets. -/
theorem prevent_all (ha : A.Countable) (hg : Admissible A)
    (T : ℕ → Set K) (ht : ∀ k, ¬ Controlled A (T k)) :
    ∃ c : Char, (∀ P ∈ A, Null c P) ∧ ∀ k, ¬ Null c (T k) := by
  obtain ⟨H, hh⟩ := RamseyGroup.lists ha
  let init : Stage := (⟨0, continuous_const⟩, ⟨∅, finite_empty⟩)
  obtain ⟨v, s, -, h⟩ := RamseyGroup.steps init
    (fun n ↦ Correct (T n.unpair.1) (⋃₀ H n))
    fun n ↦ correction (ht _) (hh.sub n) (hh.fin n)
  have hm : Monotone (fun n ↦ (s n).2.val) := by
    refine monotone_nat_of_le_succ fun n ↦ ?_
    change (s n).2.val ⊆ (s (n + 1)).2.val
    rw [(h n).2.2.1]
    exact subset_insert _ _
  have hv (n) : v n ∈ (s (n + 1)).2.val := by rw [(h n).2.2.1]; exact mem_insert _ _
  have hn {i j} (hij : i < j) : v i ≠ v j :=
    fun he ↦ (h j).2.1 (he ▸ (show v i ∈ (s j).2.val from hm hij (hv i)))
  have hi : Injective v := by
    intro i j he
    exact le_antisymm (le_of_not_gt fun h ↦ hn h he.symm) (le_of_not_gt fun h ↦ hn h he)
  obtain ⟨c, hc⟩ := limit_char fun n ↦ (s n).1.val
  have heq (n x) (hx : x ∈ ⋃₀ H n ∪ (s n).2.val) : c x = (s n).1.val x := by
    obtain ⟨m, hm', hmn⟩ := ((hc x).and (reserve_large (eventually_ge_atTop n))).exists
    rw [← hm']
    clear hm'
    induction m, hmn using Nat.le_induction with
    | base => rfl
    | succ k hk ih =>
      exact ((h k).2.2.2.2 x (union_subset_union (sUnion_mono (hh.mono hk)) (hm hk) hx)).trans ih
  refine ⟨c, fun P hp ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hh.cover P hp
    refine (show {x ∈ P | (s n).1.val x ≠ 0}.Finite from hg P hp _ (s n).1.property).subset ?_
    exact fun x hx ↦ ⟨hx.1, fun h' ↦ hx.2
      ((heq n x (Or.inl (mem_sUnion.mpr ⟨P, hn, hx.1⟩))).trans h')⟩
  have hp : Injective (Nat.pair k) := by
    intro i j he
    simpa using congrArg Nat.unpair he
  refine (infinite_range_of_injective (hi.comp hp)).mono ?_
  rintro _ ⟨j, rfl⟩
  let n := Nat.pair k j
  refine ⟨?_, fun h' ↦ (h n).2.2.2.1 ((heq _ _ (.inr (hv n))).symm.trans h')⟩
  simpa [n] using (h n).1

end TopologyByExample.Alpha.CompactRamsey

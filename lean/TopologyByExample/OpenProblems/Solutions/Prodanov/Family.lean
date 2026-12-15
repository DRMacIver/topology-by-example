/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Prodanov.Avoid
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.Algebra.Group.Subgroup.ZPowers.Lemmas
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.Group.Pointwise.Set.Finite
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

/-!
# Finding subgroups to control all integer multiples

Here we adapt the strategy of Banakh, *A quantitative generalization of
Prodanov-Stoyanov Theorem on minimal Abelian topological groups*,
arXiv:1706.05411. We need only the qualitative theorem, and can use a
single construction with factorial multiples in the hypocompact case.

Suppose that for each identity neighborhood U some nonzero multiple of X
can be covered by finitely many translates of U. Set N = j! X. The integers
k such that kX is precompact modulo N form a subgroup dℤ containing j!.
Put H equal to the closure of dX. The same integers k still characterize
precompactness modulo H. There are just finitely many nonzero residues
modulo d, so one neighborhood suffices to witness failure of precompactness
for all these residues simultaneously.

The H decrease as j increases. For each U, all sufficiently late H are
covered by finitely many translates of U. By completeness, their intersection
is compact and the H eventually lie in every uniform neighborhood of it.

In the other case there is already one neighborhood witnessing failure for
all nonzero integers. Here we simply take the trivial subgroups.

This proof was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Function Filter Topology
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.Prodanov
noncomputable section

variable {X : Type} [AddCommGroup X]

private def cover (S U : Set X) := ∃ F : Set X, F.Finite ∧ S ⊆ F + U

private lemma cover.mono {S S' U U' : Set X} (h : cover S U)
    (hs : S' ⊆ S) (hu : U ⊆ U') : cover S' U' := by
  obtain ⟨F, hf, hh⟩ := h
  exact ⟨F, hf, hs.trans (hh.trans (add_subset_add_left hu))⟩

private lemma cover.compose {S T U V : Set X}
    (h : cover S (U + T)) (ht : cover T V) : cover S (U + V) := by
  obtain ⟨F, hf, hh⟩ := h
  obtain ⟨G, hg, hg'⟩ := ht
  refine ⟨_, hf.add hg, hh.trans ?_⟩
  calc
    _ ⊆ F + (U + (G + V)) := add_subset_add_left (add_subset_add_left hg')
    _ = F + G + (U + V) := by rw [← add_assoc U, add_comm U, add_assoc, add_assoc]

private def mult (k : ℤ) : AddSubgroup X := (zsmulAddGroupHom k).range

private lemma mult_mem (k : ℤ) (x : X) : k • x ∈ (mult k : AddSubgroup X) := ⟨x, rfl⟩

private lemma mult_le {k l : ℤ} (h : k ∣ l) : (mult l : AddSubgroup X) ≤ mult k := by
  obtain ⟨a, rfl⟩ := h
  rintro _ ⟨x, rfl⟩
  exact ⟨a • x, (mul_smul k a x).symm⟩

private lemma cover.shift {k l : ℤ} {U : Set X} {H : AddSubgroup X}
    (h : cover (mult (X := X) k) (U + (H : Set X))) (hl : mult l ≤ H) :
    cover (mult (X := X) (k-l)) (U + (H : Set X)) := by
  obtain ⟨F, hf, hh⟩ := h
  refine ⟨F, hf, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨a, ha, _, ⟨u, hu, y, hy, rfl⟩, he⟩ := hh (mult_mem k x)
  change a + (u + y) = k • x at he
  refine ⟨a, ha, _, ⟨u, hu, _, H.sub_mem hy (hl (mult_mem l x)), rfl⟩, ?_⟩
  change a + (u + (y - l • x)) = (k - l) • x
  rw [sub_smul, ← he]
  abel

section

variable [TopologicalSpace X] [IsTopologicalAddGroup X]

private lemma small {U : Set X} (hU : U ∈ 𝓝 0) :
    ∃ V ∈ 𝓝 (0 : X), V - V ⊆ U := by
  have ht := (continuous_fst.sub continuous_snd).tendsto ((0 : X), (0 : X))
  change Tendsto (fun p : X × X => p.1 - p.2) (𝓝 (0,0)) (𝓝 (0 - 0)) at ht
  rw [sub_self, nhds_prod_eq] at ht
  obtain ⟨A, hA, B, hB, h⟩ := mem_prod_iff.mp (ht hU)
  refine ⟨A ∩ B, inter_mem hA hB, ?_⟩
  rintro _ ⟨x, hx, y, hy, rfl⟩
  exact h (a := (x,y)) ⟨hx.1, hy.2⟩

private lemma half {U : Set X} (hU : U ∈ 𝓝 0) :
    ∃ V ∈ 𝓝 (0 : X), V + V ⊆ U := by
  obtain ⟨V, hV, h⟩ := exists_nhds_zero_half hU
  refine ⟨V, hV, ?_⟩
  rintro _ ⟨x, hx, y, hy, rfl⟩
  exact h _ hx _ hy

private def good (N : AddSubgroup X) : AddSubgroup ℤ :=
  AddSubgroup.ofSub
    {k | ∀ U ∈ 𝓝 (0 : X), cover (mult (X := X) k) (U + (N : Set X))}
    ⟨0, by
      intro U hU
      refine ⟨{0}, finite_singleton _, ?_⟩
      rintro _ ⟨x, rfl⟩
      refine ⟨0, rfl, _, ⟨0, mem_of_mem_nhds hU, 0, N.zero_mem, rfl⟩, ?_⟩
      change 0 + (0 + 0) = (0 : ℤ) • x
      simp⟩
    (by
      intro k hk l hl U hU
      obtain ⟨V, hV, hv⟩ := small hU
      obtain ⟨F, hf, hh⟩ := hk V hV
      obtain ⟨G, hg, hg'⟩ := hl V hV
      refine ⟨_, hf.sub hg, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨a, ha, _, ⟨u, hu, y, hy, rfl⟩, he⟩ := hh (mult_mem k x)
      obtain ⟨b, hb, _, ⟨v, hv', z, hz, rfl⟩, he'⟩ := hg' (mult_mem l x)
      change a + (u + y) = k • x at he
      change b + (v + z) = l • x at he'
      refine ⟨_, sub_mem_sub ha hb, _,
        ⟨_, hv (sub_mem_sub hu hv'), _, N.sub_mem hy hz, rfl⟩, ?_⟩
      change a - b + (u - v + (y - z)) = (k - l) • x
      rw [sub_smul, ← he, ← he']
      abel)

private lemma divisor (N : AddSubgroup X) : ∃ d : ℤ, ∀ k : ℤ, k ∈ good N ↔ d ∣ k := by
  obtain ⟨d, hd⟩ := (good N).isAddCyclic_iff_exists_zmultiples_eq.mp inferInstance
  exact ⟨d, fun k => by rw [← hd, Int.mem_zmultiples_iff]⟩

private lemma good_mono {M N : AddSubgroup X} (h : M ≤ N) : good M ≤ good N := by
  intro k hk U hU
  exact (hk U hU).mono Subset.rfl (add_subset_add_left h)

private lemma good_self (n : ℤ) : n ∈ good (mult n : AddSubgroup X) := by
  intro U hU
  refine ⟨{0}, finite_singleton _, fun x hx => ?_⟩
  exact ⟨0, rfl, x, ⟨0, mem_of_mem_nhds hU, x, hx, zero_add _⟩, zero_add _⟩

private lemma cover.thicken {M : AddSubgroup X} {T U : Set X}
    (h : cover M (U + T)) {V : Set X} (hV : V ∈ 𝓝 0) :
    cover M.topologicalClosure ((U + V) + T) := by
  obtain ⟨F, hf, hh⟩ := h
  refine ⟨F, hf, fun x hx => ?_⟩
  have ht : Tendsto (fun y : X => x - y) (𝓝 x) (𝓝 0) := by
    simpa using (continuous_const (y := x) |>.tendsto x).sub (tendsto_id (x := 𝓝 x))
  obtain ⟨y, hy, hym⟩ := (mem_closure_iff_nhds.mp hx) _ (ht hV)
  obtain ⟨f, hF, _, ⟨u, hu, t, ht', rfl⟩, he⟩ := hh hym
  change f + (u + t) = y at he
  refine ⟨f, hF, _, ⟨_, add_mem_add hu (show x - y ∈ V from hy), t, ht', rfl⟩, ?_⟩
  change f + (u + (x - y) + t) = x
  rw [← he]
  abel

private lemma good_closure {N : AddSubgroup X} {d : ℤ} (hd : d ∈ good N) :
    ∀ U ∈ 𝓝 (0 : X), cover (mult (X := X) d).topologicalClosure (U + (N : Set X)) := by
  intro U hU
  obtain ⟨V, hV, hv⟩ := half hU
  exact ((hd V hV).thicken hV).mono Subset.rfl (add_subset_add hv Subset.rfl)

private lemma good_enlarge {N : AddSubgroup X} {d : ℤ} (hd : d ∈ good N) :
    good (mult (X := X) d).topologicalClosure ≤ good N := by
  intro k hk U hU
  obtain ⟨V, hV, hv⟩ := half hU
  have h := (hk V hV).compose (good_closure hd V hV)
  rw [← add_assoc] at h
  exact h.mono Subset.rfl (add_subset_add hv Subset.rfl)

private def separates (H : AddSubgroup X) (U : Set X) : Prop :=
  ∀ k : ℤ, cover (mult (X := X) k) (U + (H : Set X)) → mult k ≤ H

private lemma residue {N : AddSubgroup X} {d : ℤ} (hd : d ≠ 0)
    (hg : ∀ k : ℤ, k ∈ good N ↔ d ∣ k) :
    ∃ U ∈ 𝓝 (0 : X), separates (mult d).topologicalClosure U := by
  let H := (mult (X := X) d).topologicalClosure
  let S := {k ∈ Ico (0 : ℤ) (d.natAbs : ℤ) | ¬ d ∣ k}
  have hs : S.Finite := (finite_Ico _ _).sep _
  have chooseU (k : ℤ) : ∃ U ∈ 𝓝 (0 : X), k ∈ S → ¬ cover (mult (X := X) k) (U + (H : Set X)) := by
    by_cases hk : k ∈ S
    · have hn : k ∉ good H := fun he => hk.2 ((hg k).mp
        (good_enlarge ((hg d).mpr dvd_rfl) he))
      change ¬ ∀ U ∈ 𝓝 (0 : X), cover (mult (X := X) k) (U + (H : Set X)) at hn
      push Not at hn
      obtain ⟨U, hU, hu⟩ := hn
      exact ⟨U, hU, fun _ => hu⟩
    · exact ⟨univ, univ_mem, fun h => (hk h).elim⟩
  choose U hU hu using chooseU
  refine ⟨⋂ k ∈ S, U k, (biInter_mem hs).mpr (fun k _ => hU k), ?_⟩
  intro k hk
  by_cases hdvd : d ∣ k
  · exact (mult_le hdvd).trans (AddSubgroup.le_topologicalClosure _)
  have hi : k % d ∈ S := by
    refine ⟨⟨Int.emod_nonneg _ hd, Int.emod_lt _ hd⟩, ?_⟩
    intro h
    apply hdvd
    nth_rw 1 [← Int.emod_add_mul_ediv k d]
    exact dvd_add h (dvd_mul_right _ _)
  have hc := hk.shift (l := d * (k / d))
    ((mult_le (dvd_mul_right d _)).trans (AddSubgroup.le_topologicalClosure _))
  rw [show k - d * (k / d) = k % d from
    sub_eq_iff_eq_add.mpr (Int.emod_add_mul_ediv k d).symm] at hc
  exact (hu _ hi (hc.mono Subset.rfl (add_subset_add
    (iInter₂_subset _ hi) Subset.rfl))).elim

private lemma saturated {H : AddSubgroup X} (hs : ∃ U ∈ 𝓝 (0 : X), separates H U) :
    ∃ W ∈ 𝓝 (0 : X), (∀ k : ℤ, (∀ x : X, k • x ∈ H) ∨
      ∀ F : Set X, F.Finite → ∃ x : X, k • x ∉ F + (W - W)) ∧
      ∀ y ∈ W, ∀ z ∈ H, y - z ∈ W := by
  obtain ⟨U, hU, hu⟩ := hs
  obtain ⟨V, hV, hv⟩ := small hU
  let W := V + (H : Set X)
  have hw : W ∈ 𝓝 (0 : X) :=
    mem_of_superset hV fun y hy => ⟨y, hy, 0, H.zero_mem, add_zero _⟩
  refine ⟨W, hw, ?_, ?_⟩
  · intro k
    by_cases hle : mult k ≤ H
    · exact Or.inl fun x => hle (mult_mem k x)
    right
    intro F hF
    by_contra! h
    apply hle
    apply hu k
    refine ⟨F, hF, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨f, hf, _, ⟨_, ⟨v, hv', a, ha, rfl⟩, _, ⟨w, hw', b, hb, rfl⟩, rfl⟩, he⟩ := h x
    refine ⟨f, hf, _, ⟨_, hv (sub_mem_sub hv' hw'), _, H.sub_mem ha hb, rfl⟩, ?_⟩
    change f + (v + a - (w + b)) = k • x at he
    change f + (v - w + (a - b)) = k • x
    rw [← he]
    abel
  · rintro _ ⟨u, hu', a, ha, rfl⟩ z hz
    exact ⟨u, hu', _, H.sub_mem ha hz, by dsimp; abel⟩

private lemma family [T2Space X] :
    ∃ H : ℕ → AddSubgroup X, Antitone H ∧ (∀ j, IsClosed (H j : Set X)) ∧
      (∀ j, ∃ U ∈ 𝓝 (0 : X), separates (H j) U) ∧
      ∀ U ∈ 𝓝 (0 : X), ∃ j, cover (H j) U := by
  by_cases h : ∀ U ∈ 𝓝 (0 : X), ∃ k : ℤ, k ≠ 0 ∧ cover (mult (X := X) k) U
  · let N (j : ℕ) : AddSubgroup X := mult j.factorial
    choose d hd using fun j => divisor (N j)
    let H (j : ℕ) := (mult (X := X) (d j)).topologicalClosure
    have hgood (j) := (hd j (d j)).mpr dvd_rfl
    refine ⟨H, ?_, fun j => AddSubgroup.isClosed_topologicalClosure _, ?_, ?_⟩
    · intro i j hij
      apply AddSubgroup.topologicalClosure_mono
      apply mult_le
      apply (hd i _).mp
      exact good_mono (mult_le (Int.natCast_dvd_natCast.mpr (Nat.factorial_dvd_factorial hij)))
        (hgood j)
    · intro j
      have hdvd : d j ∣ (j.factorial : ℤ) := (hd j _).mp (good_self _)
      exact residue (ne_zero_of_dvd_ne_zero (by positivity) hdvd) (hd j)
    · intro U hU
      obtain ⟨V, hV, hv⟩ := half hU
      obtain ⟨k, hk, hc⟩ := h V hV
      have hdvd : k ∣ (k.natAbs.factorial : ℤ) :=
        Int.natAbs_dvd.mp (Int.natCast_dvd_natCast.mpr
          (Nat.dvd_factorial (Nat.pos_of_ne_zero (Int.natAbs_ne_zero.mpr hk)) le_rfl))
      exact ⟨k.natAbs, ((good_closure (hgood k.natAbs) V hV).compose
        (hc.mono (mult_le hdvd) Subset.rfl)).mono Subset.rfl hv⟩
  · push Not at h
    obtain ⟨V, hV, hv⟩ := h
    refine ⟨fun _ => ⊥, antitone_const, fun _ => ?_, fun _ => ⟨V, hV, ?_⟩, ?_⟩
    · simp
    · intro k hk
      by_cases hk' : k = 0
      · subst k
        rintro _ ⟨x, rfl⟩
        change (0 : ℤ) • x ∈ (⊥ : AddSubgroup X)
        simp
      · apply (hv k hk' (hk.mono Subset.rfl ?_)).elim
        rintro _ ⟨v, hv', z, hz, rfl⟩
        have he : z = 0 := hz
        simpa [he] using hv'
    · intro U hU
      refine ⟨0, {0}, finite_singleton _, fun x hx => ?_⟩
      exact ⟨x, hx, 0, mem_of_mem_nhds hU, add_zero _⟩

end

variable [UniformSpace X] [IsUniformAddGroup X] [CompleteSpace X] [T2Space X]

omit [T2Space X] in
private lemma converges (H : ℕ → AddSubgroup X) (hc : ∀ j, IsClosed (H j : Set X))
    (hb : ∀ U ∈ 𝓝 (0 : X), ∃ j, cover (H j) U) (p : Ultrafilter X)
    (hp : ∀ j, (H j : Set X) ∈ p) :
    ∃ x ∈ (⨅ i, H i), (p : Filter X) ≤ 𝓝 x := by
  have hca : Cauchy (p : Filter X) := by
    refine (IsUniformAddGroup.cauchy_iff_tendsto _).mpr ⟨inferInstance, ?_⟩
    intro U hU
    obtain ⟨V, hV, hv⟩ := small hU
    obtain ⟨j, F, hf, hh⟩ := hb V hV
    let : Finite F := hf
    have he : ∀ᶠ x in (p : Filter X), ∃ a : F, x - a.val ∈ V := by
      filter_upwards [show (H j : Set X) ∈ (p : Filter X) from hp j] with x hx
      obtain ⟨a, ha, v, hvm, rfl⟩ := hh hx
      exact ⟨⟨a, ha⟩, by simpa using hvm⟩
    obtain ⟨a, ha⟩ := Ultrafilter.eventually_exists_iff.mp he
    apply mem_of_superset (ha.prod_mk ha)
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    change x - y ∈ U
    simpa using hv (sub_mem_sub hx hy)
  obtain ⟨x, hx⟩ := cauchy_iff_exists_le_nhds.mp hca
  exact ⟨x, AddSubgroup.mem_iInf.mpr fun i => (hc i).mem_of_tendsto
    (tendsto_id.mono_right hx) (hp i), hx⟩

omit [T2Space X] in
private lemma approach (H : ℕ → AddSubgroup X) (hH : Antitone H)
    (hc : ∀ j, IsClosed (H j : Set X)) (hb : ∀ U ∈ 𝓝 (0 : X), ∃ j, cover (H j) U) :
    ∀ U ∈ 𝓝 (0 : X), ∃ j, (H j : Set X) ⊆ U + ((⨅ i, H i : AddSubgroup X) : Set X) := by
  intro U hU
  by_contra! h
  have hx (i) := not_subset.mp (h i)
  choose x hx hn using hx
  let p := Ultrafilter.map x (Ultrafilter.of atTop)
  have hp (j) : (H j : Set X) ∈ p := by
    apply Ultrafilter.of_le
    filter_upwards [eventually_ge_atTop j] with i hi
    exact hH hi (hx i)
  obtain ⟨y, hy, hl⟩ := converges H hc hb p hp
  have ht : Tendsto (fun z : X => z - y) (𝓝 y) (𝓝 0) := by
    simpa using (tendsto_id (x := 𝓝 y)).sub (tendsto_const_nhds (x := y))
  have he : ∀ᶠ i in (Ultrafilter.of (atTop : Filter ℕ) : Filter ℕ), x i - y ∈ U := hl (ht hU)
  obtain ⟨i, hi⟩ := he.exists
  exact hn i ⟨_, hi, y, hy, sub_add_cancel _ _⟩

/-- Complete noncompact abelian groups admit a strictly coarser Hausdorff group
topology, given the local character lemma for compact intersections. -/
public theorem coarser_of_noncompact (hn : ¬ CompactSpace X)
    (character : ∀ (K : AddSubgroup X), IsCompact (K : Set X) →
      ∀ H : ℕ → AddSubgroup X, Antitone H → (∀ n, K ≤ H n) →
      (∀ U ∈ 𝓝 (0 : X), ∃ n, (H n : Set X) ⊆ U + (K : Set X)) →
      ∀ x ∈ K, x ≠ 0 →
        ∃ (j : ℕ) (U : Set X) (χ : X →+ AddCircle (1 : ℝ)) (V : Set (AddCircle (1 : ℝ))),
          U ∈ 𝓝 x ∧ V ∈ 𝓝 0 ∧ ∀ y ∈ H j, y ∈ U → χ y ∉ V) :
    ∃ t' : TopologicalSpace X, ‹UniformSpace X›.toTopologicalSpace ≤ t' ∧
      @IsTopologicalAddGroup X t' _ ∧ @T2Space X t' ∧ t' ≠ ‹UniformSpace X›.toTopologicalSpace := by
  obtain ⟨H, hH, hc, hs, hb⟩ := family (X := X)
  let K := ⨅ i, H i
  have hin (i) : K ≤ H i := iInf_le _ i
  have hK : IsCompact (K : Set X) := by
    apply isCompact_iff_ultrafilter_le_nhds'.mpr
    intro p hp
    exact converges H hc hb p fun i => mem_of_superset hp (hin i)
  have hex : ∃ i, H i ≠ ⊤ := by
    by_contra! h
    apply hn
    apply isCompact_univ_iff.mp
    simpa [K, h] using hK
  obtain ⟨i, hi⟩ := hex
  choose W hw hh hm using fun j => saturated (hs j)
  apply coarser H hc W hw hh hm i hi
  exact fun x hx => character K hK H hH hin (approach H hH hc hb) x (AddSubgroup.mem_iInf.mpr hx)

end
end TopologyByExample.OpenProblems.Solutions.Prodanov

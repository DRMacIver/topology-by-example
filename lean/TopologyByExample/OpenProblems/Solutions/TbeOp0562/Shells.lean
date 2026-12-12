/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0562.Internal
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Finite

/-!
# Splitting the shells in an internal resolution

The obstruction to convergence uses the splitting family inside the model.
An infinite set approaching a point admits a countably infinite subset
distinguished from that point by a common countable stage. The corresponding
shell numbers form an infinite subset of the integers in the model. Splitting
this set would force both colours to occur arbitrarily close to the point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing TransitiveModel PerfectNormal

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A p 𝒮 : ZFSet.{0}}

private theorem omega_injection (ha : A ∈ M) (hp : p ∈ M)
    (hi : ¬ ∃ n ∈ ZFSet.omega, HasInjectionIn M A n) :
    HasInjectionIn M ZFSet.omega (A \ {p}) := by
  have hd := sdiff_mem ha (singleton_mem hp)
  obtain ⟨θ, hθ, hθo, f, hf, hinj, hsur⟩ := exists_hasBijectionIn_ordinal hd
  have hsub : ZFSet.omega ⊆ θ := by
    rcases isOrdinal_omega.mem_trichotomous hθo with h | h | h
    · exact hθo.isTransitive _ h
    · exact h ▸ fun _ hi ↦ hi
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp h
      have hfin : IsFiniteIn M (A \ {p}) := ⟨n, f, hf, hinj, hsur⟩
      apply (hi ((isFiniteIn_iff_exists_hasInjectionIn_omega ha).mp ?_)).elim
      refine isFiniteIn_of_subset ha (insert_mem hp hd) ?_ (isFiniteIn_insert hp hd hfin)
      intro x hx
      by_cases hxp : x = p
      · exact ZFSet.mem_insert_iff.mpr (Or.inl hxp)
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_sdiff.mpr ⟨hx, mt ZFSet.mem_singleton.mp hxp⟩)
  exact hasInjectionIn_trans omega_mem hθ hd (hasInjectionIn_of_subset omega_mem hsub)
    ⟨f, hf, hinj⟩

private theorem range_countable {f : ZFSet.{0}} (hf : f ∈ M)
    (h : ZFSet.IsFunc ZFSet.omega X f) : IsCountableIn M (ran f) := by
  have hdom := dom_eq_of_isFunc h
  refine isCountableIn_of_hasSurjectionIn (ran_mem hf) omega_mem
    ⟨f, hf, hdom ▸ (isFunction_of_isFunc h).isFunc_dom_ran, ?_⟩ isCountableIn_omega
  intro y hy
  obtain ⟨x, hxy⟩ := mem_ran.mp hy
  exact ⟨x, (ZFSet.pair_mem_prod.mp (h.1 hxy)).1, hxy⟩

private theorem differs_at {x y κ : ZFSet.{0}} (hx : x ⊆ κ) (hy : y ⊆ κ) (hne : x ≠ y) :
    ∃ i ∈ κ, ¬ (i ∈ x ↔ i ∈ y) := by
  by_contra! h
  exact hne (ZFSet.ext fun i ↦ ⟨fun hi ↦ (h i (hx hi)).mp hi, fun hi ↦ (h i (hy hi)).mpr hi⟩)

private theorem differs_before {x y i α : ZFSet.{0}} (hi : i ∈ α) (h : ¬ (i ∈ x ↔ i ∈ y)) :
    x ∩ α ≠ y ∩ α := by
  intro he
  apply h
  have hxy : i ∈ x ∩ α ↔ i ∈ y ∩ α := he ▸ Iff.rfl
  simpa only [ZFSet.mem_inter, hi, and_true] using hxy

/-- A countable set away from a point is already separated from it by the
projections to a single countable stage. -/
private theorem common_stage (ha : A ∈ M) (haX : A ⊆ powersetIn M (aleph1In M))
    (hi : ¬ ∃ n ∈ ZFSet.omega, HasInjectionIn M A n)
    (hp : p ∈ powersetIn M (aleph1In M)) :
    ∃ B ∈ M, B ⊆ A ∧ B.toSet.Infinite ∧ ∃ α ∈ aleph1In M, ∀ x ∈ B, x ∩ α ≠ p ∩ α := by
  have hw := aleph1In_mem (M := M)
  obtain ⟨hpM, hps⟩ := (mem_powersetIn hw).mp hp
  obtain ⟨f, hf, hinj⟩ := omega_injection ha hpM hi
  let Step := fun n (_ : ZFSet.{0}) i ↦ ∃ x ∈ A, ZFSet.pair n x ∈ f ∧ ¬ (i ∈ x ↔ i ∈ p)
  have hd : Definable3 M Step :=
    (Delta0Pred.bex_const trans ha ((Delta0Pred.pair_mem_const trans nonempty hf 1 0).and
      ((Delta0Pred.mem nonempty 3 0).iff (Delta0Pred.mem_const hpM 3)).not)).toDefinable
  obtain ⟨g, hg, hstep⟩ := exists_ord_seq_of_step omega_mem isOrdinal_omega hw
    omega_mem_aleph1In hd (fun n hn _ _ _ _ ↦ by
      obtain ⟨x, hnx, _⟩ := hinj.1.2 n hn
      obtain ⟨hx, hne⟩ := ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (hinj.1.1 hnx)).2
      obtain ⟨i, hwi, hdiff⟩ := differs_at ((mem_powersetIn hw).mp (haX hx)).2 hps
        (mt ZFSet.mem_singleton.mpr hne)
      exact ⟨i, hwi, x, hx, hnx, hdiff⟩)
  obtain ⟨hgM, hgf⟩ := (mem_funsIn omega_mem hw).mp hg
  have hs : ran g ⊆ aleph1In M := by
    intro i hi
    obtain ⟨n, hn⟩ := mem_ran.mp hi
    exact (ZFSet.pair_mem_prod.mp (hgf.1 hn)).2
  obtain ⟨α, hα, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hgM) hs
    (range_countable hgM hgf)
  refine ⟨ran f, ran_mem hf, ?_, ?_, α, hα, ?_⟩
  · intro x hx
    obtain ⟨n, hn⟩ := mem_ran.mp hx
    exact (ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (hinj.1.1 hn)).2).1
  · have hfinj : Function.Injective (fun n : ℕ ↦ apply f (zfNat n)) :=
      fun n m h ↦ zfNat_injective (hinj.apply_inj (zfNat_mem_omega n) (zfNat_mem_omega m) h)
    refine (Set.infinite_range_of_injective hfinj).mono ?_
    rintro _ ⟨n, rfl⟩
    exact mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hinj.1)
      ((dom_eq_of_isFunc hinj.1).symm ▸ zfNat_mem_omega n)⟩
  · intro x hx
    obtain ⟨n, hnx⟩ := mem_ran.mp hx
    have hn := (ZFSet.pair_mem_prod.mp (hinj.1.1 hnx)).1
    obtain ⟨y, _, hny, hdif⟩ := hstep n hn
    obtain rfl := (isFunction_of_isFunc hinj.1).2 _ _ _ hnx hny
    exact differs_before (hb _ (mem_ran.mpr ⟨n, pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ hn)⟩)) hdif

/-- Shells at a point over each stage of the resolution. Off the fibre the
shell number is locally constant. Near the point the numbers grow without
bound, and each splitter eventually decides their colour. -/
def ShellsIn (M : Set ZFSet.{0}) [TransitiveModel M] (T 𝒮 : ZFSet.{0}) : Prop :=
  let X := powersetIn M (aleph1In M)
  ∀ p ∈ X, ∀ α ∈ aleph1In M, ∃ r ∈ M, ZFSet.IsFunc X ZFSet.omega r ∧
    (∀ y ∈ X, y ∩ α ≠ p ∩ α → ∃ V ∈ T, y ∈ V ∧
      ∀ z ∈ V, z ∩ α ≠ p ∩ α ∧ apply r z = apply r y) ∧
    (∀ N ∈ ZFSet.omega, ∃ U ∈ T, p ∈ U ∧
      ∀ x ∈ U, x ∩ α ≠ p ∩ α → N ∈ apply r x) ∧
    ∀ S ∈ 𝒮, ∃ U ∈ T, p ∈ U ∧
      ((∀ x ∈ U, x ∩ α ≠ p ∩ α → apply r x ∈ S) ∨
        ∀ x ∈ U, x ∩ α ≠ p ∩ α → apply r x ∉ S)

/-- Local constancy away from each fibre separates points. -/
theorem ShellsIn.hausdorff (h : ShellsIn M T 𝒮) :
    HausdorffIn (powersetIn M (aleph1In M)) T := by
  intro a ha b hb hne
  obtain ⟨i, hi, hd⟩ := differs_at ((mem_powersetIn aleph1In_mem).mp hb).2
    ((mem_powersetIn aleph1In_mem).mp ha).2 hne.symm
  obtain ⟨r, _, hr, hloc, hlarge, _⟩ := h a ha (insert i i) (isLimitOrdinal_aleph1In.2.2 i hi)
  obtain ⟨V, hv, hbV, hV⟩ := hloc b hb (differs_before (ZFSet.mem_insert _ _) hd)
  obtain ⟨U, hu, haU, hU⟩ := hlarge _ (apply_mem_codomain hr hb)
  refine ⟨U, hu, V, hv, haU, hbV, fun z _ ⟨hzU, hzV⟩ ↦ ?_⟩
  obtain ⟨hdiff, heq⟩ := hV z hzV
  exact ZFSet.mem_irrefl _ (heq ▸ hU z hzU hdiff : apply r b ∈ apply r b)

private theorem infinite_of_unbounded (hi : IsInfiniteSubOmega A) : A.toSet.Infinite := by
  intro hfin
  obtain ⟨m, hm⟩ := (hfin.preimage zfNat_injective.injOn).bddAbove
  obtain ⟨n, hn, hmn⟩ := hi.2 _ (zfNat_mem_omega m)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hi.1 hn)
  exact (zfNat_mem_iff.mp hmn).not_ge (hm (show k ∈ zfNat ⁻¹' A.toSet from hn))

/-- The splitting argument can be carried out using just the sets in the model. -/
theorem ShellsIn.not_converges (h : ShellsIn M T 𝒮)
    (hsplit : ∀ A ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega A →
      ∃ S ∈ 𝒮, IsInfiniteSubOmega (A ∩ S) ∧ IsInfiniteSubOmega (A \ S)) :
    ¬ ConvergesIn M (powersetIn M (aleph1In M)) T := by
  rintro ⟨p, hp, A, ha, has, hi, hconv⟩
  obtain ⟨B, hb, hba, hbi, α, hα, hdiff⟩ := common_stage ha has hi hp
  obtain ⟨r, hr, hrf, _, hlarge, hdecide⟩ := h p hp α hα
  let D := ZFSet.sep (fun n ↦ ∃ x ∈ B, ZFSet.pair x n ∈ r) ZFSet.omega
  have hd : D ∈ M := by
    apply sep_mem_of_definable _ omega_mem
    exact (Delta0Pred.bex_const trans hb
      (Delta0Pred.pair_mem_const trans nonempty hr 0 1)).toDefinable
  have hflarge : IsInfiniteSubOmega D := by
    refine ⟨ZFSet.sep_subset, fun N hN ↦ ?_⟩
    obtain ⟨U, hu, hpu, hU⟩ := hlarge N hN
    obtain ⟨F, hf, _, hfin, huf⟩ := hconv U hu hpu
    have hff := finite_members ((isFiniteIn_iff_exists_hasInjectionIn_omega hf).mpr hfin)
    obtain ⟨x, hx, hnot⟩ := Set.not_subset.mp (fun hsub ↦ hbi (hff.subset hsub))
    have hxB : x ∈ B := hx
    obtain ⟨n, hxn, _⟩ := hrf.2 x (has (hba hxB))
    refine ⟨n, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hrf.1 hxn)).2, x, hxB, hxn⟩, ?_⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hrf) hxn]
    exact hU x ((huf x (hba hxB)).resolve_right hnot) (hdiff x hxB)
  obtain ⟨S, hs, hin, hout⟩ := hsplit D ((mem_powersetIn omega_mem).mpr ⟨hd, hflarge.1⟩)
    hflarge
  obtain ⟨U, hu, hpu, hU⟩ := hdecide S hs
  obtain ⟨F, hf, _, hfin, huf⟩ := hconv U hu hpu
  have hff := (finite_members ((isFiniteIn_iff_exists_hasInjectionIn_omega hf).mpr hfin)).image
    (apply r)
  have hboth {C : ZFSet.{0}} (hc : IsInfiniteSubOmega C) (hsub : C ⊆ D) :
      ∃ x ∈ U, x ∩ α ≠ p ∩ α ∧ apply r x ∈ C := by
    obtain ⟨n, hn, hn'⟩ := Set.not_subset.mp (fun hsub' ↦
      infinite_of_unbounded hc (hff.subset hsub'))
    obtain ⟨x, hx, hxn⟩ := (ZFSet.mem_sep.mp (hsub hn)).2
    have he := apply_eq_of_mem (isFunction_of_isFunc hrf) hxn
    exact ⟨x, (huf x (hba hx)).resolve_right fun hxf ↦ hn' ⟨x, hxf, he⟩, hdiff x hx, he ▸ hn⟩
  rcases hU with hU | hU
  · obtain ⟨x, hx, hdiff', hn⟩ := hboth hout fun _ hy ↦ (ZFSet.mem_sdiff.mp hy).1
    exact (ZFSet.mem_sdiff.mp hn).2 (hU x hx hdiff')
  · obtain ⟨x, hx, hdiff', hn⟩ := hboth hin fun _ hy ↦ (ZFSet.mem_inter.mp hy).1
    exact hU x hx hdiff' (ZFSet.mem_inter.mp hn).2

/-- A compact resolution for an internal family of subsets of `ω` of
size at most `ℵ₁`. The topology must be compact, with uncountably many clopen
coordinates, and must realize the shell conditions for that family. -/
def CompactResolutionIn (M : Set ZFSet.{0}) [TransitiveModel M] (𝒮 : ZFSet.{0}) : Prop :=
  let X := powersetIn M (aleph1In M)
  ∃ T ∈ M, IsTopologyIn M X T ∧ CompactIn M X T false ∧ ShellsIn M T 𝒮 ∧
    ∃ I ∈ M, I ⊆ aleph1In M ∧ ¬ IsCountableIn M I ∧ ClopenCoordinates X T I

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

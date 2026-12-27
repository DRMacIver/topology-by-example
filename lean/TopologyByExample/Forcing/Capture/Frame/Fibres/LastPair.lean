/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Product
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Last

/-!
# Uniform last-coordinate witnesses in a joint test

Place the second block before the first and require the final coordinate
to be different from all the others. The section property then supplies a
constant witness, even when the parameter entries repeat. The same test
also has a uniform support for its small sections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureTraces CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m n t v w : ZFSet.{u}}
  {k l : ℕ} {R : ZFSet.{u} → ZFSet.{u} → Prop}

namespace TupleSplit

variable (s : TupleSplit V X k (l + 1))

/-- The last entry of the final block is the last entry of the joint tuple. -/
theorem last (hv : v ∈ tuples V X (zfNat (k + (l + 1)))) :
    apply (apply s.snd v) (zfNat l) = apply v (zfNat (k + l)) :=
  s.final _ hv (Fin.last l)

/-- Changing only the last entry leaves the first block fixed. -/
theorem same_init (hx : X ∈ V) (hv : v ∈ tuples V X (zfNat (k + (l + 1))))
    (hw : w ∈ tuples V X (zfNat (k + (l + 1)))) (he : Same (zfNat (k + l)) v w) :
    apply s.fst v = apply s.fst w ∧ Same (zfNat l) (apply s.snd v) (apply s.snd w) := by
  have ht := fun {v} (h : v ∈ tuples V X (zfNat k)) ↦ (mem_tuples hx (zfNat_mem_omega k)).mp h
  constructor
  · refine func_ext (ht (apply_mem_codomain s.left.func hv))
      (ht (apply_mem_codomain s.left.func hw)) fun i hi ↦ ?_
    rw [s.initial _ hv _ hi, s.initial _ hw _ hi]
    exact he _ (zfNat_subset_iff.mpr (Nat.le_add_right k l) hi)
  intro i hi
  obtain ⟨i, rfl⟩ := index_cases hi
  exact (s.final _ hv i.castSucc).trans
    ((he _ (index_mem (Fin.natAdd k i))).trans (s.final _ hw i.castSucc).symm)

/-- Freshness in the final block and avoidance of the first block together
give freshness over the joint prefix. -/
theorem last_fresh (hx : X ∈ V) (hv : v ∈ tuples V X (zfNat (k + (l + 1))))
    (ha : apply (apply s.snd v) (zfNat l) ∉ ran (apply s.fst v))
    (hf : ∀ i ∈ zfNat l, apply (apply s.snd v) (zfNat l) ≠ apply (apply s.snd v) i) :
    ∀ i ∈ zfNat (k + l), apply v (zfNat (k + l)) ≠ apply v i := by
  intro i hi
  rw [← s.last hv]
  obtain ⟨i, rfl⟩ := index_cases hi
  cases i using Fin.addCases with
  | left i =>
    have ht := (mem_tuples hx (zfNat_mem_omega _)).mp (apply_mem_codomain s.left.func hv)
    exact fun he ↦ ha ((CohenSymmetry.range_iff ht).mpr
      ⟨_, index_mem i, (s.initial _ hv _ (index_mem i)).trans he.symm⟩)
  | right i =>
    exact fun he ↦ hf _ (index_mem i) (he.trans (s.final _ hv i.castSucc).symm)

end TupleSplit

/-- Ordinary and fresh witnesses for the last coordinate of a joint Borel test.
Only tuples with a last entry outside both parameter blocks are considered. -/
theorem BorelPair.last_sections (h : BorelPair V X (more m) n R) (hx : X ∈ V)
    (hr : X ⊆ omegaFunsIn V) (hs : Sections V X) (hf : FreshSections V X)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    ∃ D ∈ cntSubsetsIn V X, ∀ t ∈ tuples V X (more m), ∀ z ∈ tuples V X n, R t z →
      apply t m ∉ ran z → (∀ i ∈ m, apply t m ≠ apply t i) →
      (∃ u ∈ tuples V X (more m), Same m t u ∧ apply u m ∈ D ∧ R u z) ∧
      (apply t m ∉ D → ∀ A ∈ cntSubsetsIn V X,
        ∃ u ∈ tuples V X (more m), Same m t u ∧ apply u m ∉ A ∧ R u z) := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨s⟩ := exists_tupleSplit hx k (l + 1)
  let a := zfNat.{u} (k + l)
  have ho : a ∈ ZFSet.omega := zfNat_mem_omega _
  have hv := trans (omega_mem (M := V)) ho
  have hw := insert_mem hv hv
  have hd : Definable2 V fun i t ↦ apply t a ≠ apply t i := by zfdef [def_app, app_mem]
  have ht := Test.all hx hw hv (countable_index ho) hd fun _ hi ↦
    test_ne hx hr (ZFSet.omega_succ ho) (ZFSet.mem_insert _ _) (old_index _ hi)
  have hb := ht.and (h.swap _ (ZFSet.omega_succ ho) _ _ s.left s.right) hx hw
  obtain ⟨D, hd, hdx, hdc, hD⟩ := hs _ ho _ hb
  obtain ⟨F, he, hex, hec, hF⟩ := hf _ ho _ hb
  refine ⟨_, union_exclusions hx ((mem_cntSubsetsIn hx).mpr ⟨hd, hdx, hdc⟩)
    ((mem_cntSubsetsIn hx).mpr ⟨he, hex, hec⟩), ?_⟩
  intro t ht z hz hR ha hn
  obtain ⟨v, hv, rfl, rfl⟩ := s.join _ hz _ ht
  have hl := s.last_fresh hx hv ha hn
  have hmem : v ∈ ZFSet.sep (fun v ↦ (∀ i ∈ a, apply v a ≠ apply v i) ∧
      R (apply s.snd v) (apply s.fst v)) (tuples V X (more a)) :=
    ZFSet.mem_sep.mpr ⟨hv, hl, hR⟩
  constructor
  · obtain ⟨w, hw, hsame, hlast⟩ := hD v hmem
    obtain ⟨hw, hwf, hwr⟩ := ZFSet.mem_sep.mp hw
    obtain ⟨heq, hs'⟩ := s.same_init hx hv hw hsame
    refine ⟨_, apply_mem_codomain s.right.func hw, hs', ?_, heq.symm ▸ hwr⟩
    rw [s.last hw]
    refine ZFSet.mem_union.mpr (.inl (hlast.resolve_right ?_))
    rintro ⟨i, hi, e⟩
    exact hwf _ hi (e.trans (hsame _ hi))
  intro hnot A hA
  rw [s.last hv] at hnot
  obtain ⟨w, hw, hsame, hlast⟩ :=
    hF v hmem (fun h ↦ hnot (ZFSet.mem_union.mpr (.inr h))) hl _ hA
  obtain ⟨hw, -, hwr⟩ := ZFSet.mem_sep.mp hw
  obtain ⟨heq, hs'⟩ := s.same_init hx hv hw hsame
  exact ⟨_, apply_mem_codomain s.right.func hw, hs', by rwa [s.last hw], heq.symm ▸ hwr⟩

end TopologyByExample.Forcing.CaptureFrame

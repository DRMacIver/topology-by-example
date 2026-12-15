/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Analysis.Real.Cardinality

/-!
# A sequentially compact, totally separated space that is not a Baire space

Let `C = ℕ → Bool` be the Cantor space. The points are the functions `f : ℝ → C` that are
constant, with value the *level* of `f`, off a countable set. Take the pointwise topology and
make open, in addition, the sets `L n` of points whose level `c` has first nonzero coordinate at
index at least `n`.

* Every `L n` is dense: a point can be changed off any finite set of coordinates to have any
  level, in particular one in `L n` and in every `L m` containing the point. Their intersection
  is empty, so the space is not a Baire space.
* The space is sequentially compact: the exceptional sets of a sequence lie in one countable
  set `E`, so the sequence is controlled by its restrictions to `E` and its levels, which lie in
  a compact metrizable space; a convergent subsequence there converges in the space, since the
  sets `L n` are pulled back from open sets of levels.
* The space is totally separated, since its topology is finer than the pointwise one.
  Hence it is also countably compact and Hausdorff.

The declarations are in the namespace `TopologyByExample.SigmaLevel`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.SigmaLevel

/-- The Cantor space, the alphabet of the levels. -/
abbrev C : Type := ℕ → Bool

/-- Functions `ℝ → C` that are constant off a countable set. -/
@[ext]
structure Pt : Type where
  /-- The underlying function. -/
  val : ℝ → C
  /-- The function is constant off a countable set. -/
  prop : ∃ c : C, {x | val x ≠ c}.Countable

/-- A function constant off a countable set has only one such constant value. -/
theorem eqOfCountable {g : ℝ → C} {c c' : C} (h : {x | g x ≠ c}.Countable)
    (h' : {x | g x ≠ c'}.Countable) : c = c' := by
  obtain ⟨x, hx⟩ : ∃ x, x ∉ {x | g x ≠ c} ∪ {x | g x ≠ c'} := by
    by_contra hne
    push Not at hne
    exact Cardinal.not_countable_real ((h.union h').mono fun x _ ↦ hne x)
  simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hx
  exact hx.1.symm.trans hx.2

/-- The level of a point: its value off a countable set. -/
noncomputable def level (f : Pt) : C := f.prop.choose

/-- A point takes its level off a countable set. -/
theorem levelSpec (f : Pt) : {x | f.val x ≠ level f}.Countable := f.prop.choose_spec

/-- The level is the value taken off a countable set. -/
theorem levelEq {f : Pt} {c : C} (h : {x | f.val x ≠ c}.Countable) : level f = c :=
  eqOfCountable (levelSpec f) h

/-- Nonzero levels with no `1` before index `n`. -/
def D (n : ℕ) : Set C := {a | (∀ j < n, a j = false) ∧ ∃ k, a k = true}

/-- The sets `D n` are open. -/
theorem isOpenD (n : ℕ) : IsOpen (D n) := by
  change IsOpen ({a : C | ∀ j < n, a j = false} ∩ {a | ∃ k, a k = true})
  refine IsOpen.inter ?_ ?_
  · have : {a : C | ∀ j < n, a j = false} = ⋂ j ∈ Finset.range n, {a | a j = false} := by
      ext; simp
    rw [this]
    exact isOpen_biInter_finset fun j _ ↦ by
      change IsOpen ((fun a : C ↦ a j) ⁻¹' {false})
      exact (isOpen_discrete _).preimage (continuous_apply j)
  · have : {a : C | ∃ k, a k = true} = ⋃ k, {a | a k = true} := by ext; simp
    rw [this]
    exact isOpen_iUnion fun k ↦ by
      change IsOpen ((fun a : C ↦ a k) ⁻¹' {true})
      exact (isOpen_discrete _).preimage (continuous_apply k)

/-- The points whose level lies in `D n`. -/
def L (n : ℕ) : Set Pt := {f | level f ∈ D n}

/-- The pointwise topology, refined by making every `L n` open. -/
instance : TopologicalSpace Pt :=
  TopologicalSpace.induced Pt.val inferInstance ⊓ TopologicalSpace.generateFrom (range L)

/-- The neighbourhoods of a point. -/
theorem nhdsEq (f : Pt) :
    𝓝 f = comap Pt.val (𝓝 f.val) ⊓ ⨅ s ∈ {s | f ∈ s ∧ s ∈ range L}, 𝓟 s := by
  have h := @nhds_inf Pt (TopologicalSpace.induced Pt.val inferInstance)
    (TopologicalSpace.generateFrom (range L)) f
  rw [nhds_induced] at h
  exact h.trans (congrArg (comap Pt.val (𝓝 f.val) ⊓ ·) TopologicalSpace.nhds_generateFrom)

/-- The underlying function depends continuously on the point. -/
theorem continuousVal : Continuous Pt.val :=
  continuous_iff_le_induced.2 inf_le_left

/-- The sets `L n` are open. -/
theorem isOpenL (n : ℕ) : IsOpen (L n) :=
  TopologicalSpace.le_def.1 (inf_le_right : (inferInstance : TopologicalSpace Pt) ≤ _) _
    (TopologicalSpace.GenerateOpen.basic _ ⟨n, rfl⟩)

/-- The sets `L n` are dense. -/
theorem denseL (n : ℕ) : Dense (L n) := by
  classical
  intro f
  rw [mem_closure_iff_nhds, nhdsEq]
  intro t ht
  obtain ⟨A, hA, B, hB, rfl⟩ := mem_inf_iff.1 ht
  obtain ⟨V, hV, hVA⟩ := mem_comap.1 hA
  rw [nhds_pi, Filter.mem_pi'] at hV
  obtain ⟨I, tt, htt, hsub⟩ := hV
  obtain ⟨d, hdn, hdm⟩ : ∃ d : C, d ∈ D n ∧ ∀ m, level f ∈ D m → d ∈ D m := by
    by_cases hc : ∃ k, level f k = true
    · obtain ⟨k, hk⟩ := hc
      refine ⟨fun j ↦ decide (j = n + k), ⟨fun j hj ↦ ?_, n + k, by simp⟩,
        fun m hm ↦ ⟨fun j hj ↦ ?_, n + k, by simp⟩⟩
      · simp only [decide_eq_false_iff_not]; omega
      · have hkm : m ≤ k := by
          by_contra h
          have := hm.1 k (by omega)
          rw [hk] at this
          exact Bool.noConfusion this
        simp only [decide_eq_false_iff_not]; omega
    · refine ⟨fun j ↦ decide (j = n), ⟨fun j hj ↦ ?_, n, by simp⟩, fun m hm ↦ absurd hm.2 hc⟩
      simp only [decide_eq_false_iff_not]; omega
  have hcount : {x | (fun x ↦ if x ∈ I then f.val x else d) x ≠ d}.Countable := by
    refine (I.finite_toSet.subset fun x hx ↦ ?_).countable
    by_contra hxI
    have hxI' : x ∉ I := fun h ↦ hxI (Finset.mem_coe.2 h)
    simp [hxI'] at hx
  let y : Pt := ⟨fun x ↦ if x ∈ I then f.val x else d, ⟨d, hcount⟩⟩
  have hly : level y = d := levelEq hcount
  have hT : 𝓟 {g : Pt | ∀ m, f ∈ L m → g ∈ L m} ≤
      ⨅ s ∈ {s | f ∈ s ∧ s ∈ range L}, 𝓟 s := by
    refine le_iInf₂ fun s hs ↦ principal_mono.2 fun g hg ↦ ?_
    obtain ⟨hfs, m, rfl⟩ := hs
    exact hg m hfs
  refine ⟨y, ⟨hVA (hsub fun i hi ↦ ?_), hT hB fun m hm ↦ ?_⟩, ?_⟩
  · simp only [y, Finset.mem_coe.1 hi, ite_true]
    exact mem_of_mem_nhds (htt i)
  · change level y ∈ D m
    rw [hly]
    exact hdm m hm
  · change level y ∈ D n
    rw [hly]
    exact hdn

/-- The space is nonempty. -/
instance : Nonempty Pt := ⟨⟨fun _ ↦ fun _ ↦ false, ⟨fun _ ↦ false, by simp⟩⟩⟩

/-- The space is not a Baire space. -/
theorem notBaireSpace : ¬ BaireSpace Pt := by
  intro _
  have hd := dense_iInter_of_isOpen_nat isOpenL denseL
  have hempty : ⋂ n, L n = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun f hf ↦ ?_
    rw [mem_iInter] at hf
    obtain ⟨k, hk⟩ := (hf 0).2
    have := (hf (k + 1)).1 k (Nat.lt_succ_self k)
    rw [hk] at this
    exact Bool.noConfusion this
  rw [hempty] at hd
  simpa using hd (Classical.arbitrary Pt)

/-- The space is Hausdorff. -/
theorem t2Space : T2Space Pt :=
  T2Space.of_injective_continuous (fun _ _ h ↦ Pt.ext h) continuousVal

/-- The space is totally separated. -/
theorem totallySeparatedSpace : TotallySeparatedSpace Pt := by
  refine ⟨fun f _ g _ hfg ↦ ?_⟩
  obtain ⟨x, hx⟩ : ∃ x, f.val x ≠ g.val x := by
    by_contra h
    push Not at h
    exact hfg (Pt.ext (funext h))
  obtain ⟨k, hk⟩ : ∃ k, f.val x k ≠ g.val x k := by
    by_contra h
    push Not at h
    exact hx (funext h)
  have hcont : Continuous fun h : Pt ↦ h.val x k :=
    (continuous_apply k).comp ((continuous_apply x).comp continuousVal)
  set U : Set Pt := (fun h : Pt ↦ h.val x k) ⁻¹' {f.val x k}
  refine ⟨U, Uᶜ, (isOpen_discrete _).preimage hcont,
    ((isClosed_discrete _).preimage hcont).isOpen_compl, rfl, fun h ↦ hk h.symm, by simp,
    disjoint_compl_right⟩

/-- The space is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace Pt := by
  classical
  refine ⟨fun u _ ↦ ?_⟩
  set E : Set ℝ := ⋃ k, {x | (u k).val x ≠ level (u k)}
  have hE : E.Countable := countable_iUnion fun k ↦ levelSpec (u k)
  have : Countable E := hE.to_subtype
  let ψ : ℕ → (E → C) × C := fun k ↦ (fun e ↦ (u k).val e, level (u k))
  obtain ⟨⟨r, c⟩, φ, hφ, hψ⟩ := SeqCompactSpace.tendsto_subseq ψ
  have hout : ∀ k, ∀ x ∉ E, (u k).val x = level (u k) := fun k x hx ↦ by
    by_contra h
    exact hx (mem_iUnion.2 ⟨k, h⟩)
  have hcount : {x | (fun x ↦ if hx : x ∈ E then r ⟨x, hx⟩ else c) x ≠ c}.Countable := by
    refine hE.mono fun x hx ↦ ?_
    by_contra hxE
    simp [hxE] at hx
  let a : Pt := ⟨fun x ↦ if hx : x ∈ E then r ⟨x, hx⟩ else c, ⟨c, hcount⟩⟩
  have hla : level a = c := levelEq hcount
  refine ⟨a, mem_univ _, φ, hφ, ?_⟩
  rw [nhdsEq, tendsto_inf, tendsto_comap_iff]
  constructor
  · refine tendsto_pi_nhds.2 fun x ↦ ?_
    by_cases hx : x ∈ E
    · have := (((continuous_apply (⟨x, hx⟩ : E)).comp continuous_fst).tendsto (r, c)).comp hψ
      simpa [a, hx, ψ, Function.comp_def] using this
    · have := (continuous_snd.tendsto (r, c)).comp hψ
      simpa [a, hx, ψ, Function.comp_def, hout _ x hx] using this
  · simp only [tendsto_iInf, tendsto_principal]
    rintro s ⟨has, n, rfl⟩
    have hc : c ∈ D n := hla ▸ has
    have := ((continuous_snd.tendsto (r, c)).comp hψ) ((isOpenD n).mem_nhds hc)
    simpa [L, ψ, Function.comp_def] using this

end TopologyByExample.SigmaLevel

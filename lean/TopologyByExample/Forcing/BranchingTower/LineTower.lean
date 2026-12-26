/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BranchingTower.Tower
public import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import all TopologyByExample.Forcing.Examples.DominatingNumberBase
import all TopologyByExample.Forcing.BoundedQSet.Ground
import all TopologyByExample.Forcing.ShortIteration.Guess
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.PartitionTight.Stage
import all TopologyByExample.Forcing.PartitionTight.System
import all TopologyByExample.Forcing.PartitionTight.Ground
import all TopologyByExample.Forcing.BranchingTower.DenseTower
import TopologyByExample.Forcing.Internal.Naturals

/-!
# Lines whose marks form a branching tower

We repeat the recursion for a partition of the Cantor space into closed sets and a tower formed by
the marks on the lines. At each step of the construction of a line the mark is now taken from a
prescribed cone of the tree of finite binary sequences, so that the marks meet every cone. Hence
the rows `A` of the tower can be chosen converging to different branches.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel PartitionForcing BoundedQSet PartitionTight PPointLimit Encodable
open PartitionQSet (Lines)

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- There is a stage for all data in the model such that the marks are taken from the rows of a
given set in the model. -/
private theorem exists_isStage {G y : Set ℕ} (hG : G ∈ reals V) (hyV : y ∈ reals V)
    (hy : ∀ j m : ℕ, ∃ k ∈ {k | Nat.pair j k ∈ y}, m ≤ k) :
    ∃ U ∈ reals V, IsStage G U ∧ ∀ j v, InRow U 0 (j + 1) v →
      Nat.pair j v.unpair.1 ∈ y := by
  have hA := arithClosed_reals (V := V)
  have hyA : Ar (reals V) (fun n : ℕ ↦ n ∈ y) := by
    unfold Ar; simpa using hyV
  obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × ℕ × ℕ → Prop, Ar (reals V) Q ∧ ∀ i m x, Advance (setsOf G)
      (treesOf G) i m.unpair.2 x.unpair.1 x.unpair.2 ↔ Q (i, m, x) :=
    ⟨_, uar_advance.ar hG hG, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨f, hf0, hf, hfA⟩ := Ar.exists_seq hA
    (R := fun j v v' ↦ Nat.pair j v'.unpair.1 ∈ y ∧ Q (j, v, v'))
    (by arith hA [hQ, hyA, Primrec₂.natPair, Primrec.unpair]) fun j v ↦ by
      obtain ⟨z, B, hz, hs⟩ := exists_advance (setsOf G) (treesOf G) (hy j) j v.unpair.2
      exact ⟨Nat.pair z B, by simpa using hz, (h _ _ _).mp (by simpa using hs)⟩
  obtain ⟨F, hF, hFf⟩ : ∃ F : ℕ × ℕ → Prop, Ar (reals V) F ∧ ∀ j v, f j = v ↔ F (j, v) :=
    ⟨_, hfA, fun _ _ ↦ Iff.rfl⟩
  let U₀ : Set ℕ := {n | F n.unpair.2.unpair ∧ n.unpair.1 = 0}
  have hU₀ : U₀ ∈ reals V := by
    have : Ar (reals V) (fun n : ℕ ↦ F n.unpair.2.unpair ∧ n.unpair.1 = 0) := by
      arith hA [hF, Primrec.unpair]
    unfold Ar at this
    simpa using this
  obtain ⟨W, hW, hW'⟩ : ∃ W : ℕ × Str → Prop, Ar (reals V) W ∧ ∀ i s,
      s ∈ stageSet (setsOf G) (PartitionTight.Bound U₀) i ↔ W (i, s) :=
    ⟨_, uar_stageSet.ar hG hU₀, fun _ _ ↦ Iff.rfl⟩
  let U : Set ℕ := {n | (F n.unpair.2.unpair ∧ n.unpair.1 = 0) ∨ (n.unpair.1 = 1 ∧
    ∃ s : Str, encode s = n.unpair.2.unpair.2 ∧ W (n.unpair.2.unpair.1, s))}
  have hU : U ∈ reals V := by
    have : Ar (reals V) (fun n : ℕ ↦ (F n.unpair.2.unpair ∧ n.unpair.1 = 0) ∨ (n.unpair.1 = 1 ∧
        ∃ s : Str, encode s = n.unpair.2.unpair.2 ∧ W (n.unpair.2.unpair.1, s))) := by
      arith hA [hF, hW, Primrec.unpair]
    unfold Ar at this
    simpa using this
  have hU0 (j v : ℕ) : InRow U 0 j v ↔ f j = v := by simp [InRow, U, hFf]
  have hU0' (j v : ℕ) : InRow U₀ 0 j v ↔ f j = v := by simp [InRow, U₀, hFf]
  have hB : PartitionTight.Bound U = PartitionTight.Bound U₀ := by
    funext m b
    simp only [PartitionTight.Bound, hU0, hU0']
  refine ⟨U, hU, ⟨fun j ↦ ⟨_, (hU0 j _).mpr rfl⟩, fun j v v' hv hv' ↦ ?_, fun j v v' hv hv' ↦ ?_,
    fun i s ↦ ?_⟩, fun j v hv ↦ ?_⟩
  · exact ((hU0 _ _).mp hv).symm.trans ((hU0 _ _).mp hv')
  · rw [← (hU0 _ _).mp hv, ← (hU0 _ _).mp hv']
    exact (h _ _ _).mpr (hf j).2
  · rw [hB]
    simp [InRow, U, hW']
  · rw [← (hU0 _ _).mp hv]
    exact (hf j).1

/-- A sequence of sets as in the construction of the tower gives a tower. -/
private theorem exists_isTower_of_steps {W T q φ : ZFSet.{u}} (hT : T ∈ V)
    (hTf : ZFSet.IsFunc (aleph1In V) (powersetIn V ZFSet.omega) T)
    (hφs : ∀ g ∈ omegaFunsIn V, ∃ α ∈ aleph1In V, ZFSet.pair α g ∈ φ)
    (hqi : ∀ {α x w}, ZFSet.pair α (ZFSet.pair x w) ∈ q ↔ α ∈ aleph1In V ∧
      ZFSet.pair x w ∈ ZFSet.prod ZFSet.omega ZFSet.omega ∧
        ∃ g ∈ omegaFunsIn V, ZFSet.pair α g ∈ φ ∧ ZFSet.pair x w ∈ g)
    (hstep : ∀ α ∈ aleph1In V,
      Step W (powersetIn V ZFSet.omega) q α (restrict T α) (apply T α)) :
    ∃ B ∈ V, ∃ A ∈ V, IsTower V (aleph1In V) B A ∧
      (∀ i ∈ aleph1In V, ∀ c ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
        ∃ k ∈ ZFSet.omega.{u}, m ⊆ k ∧ ZFSet.pair i k ∈ A ∧ ZFSet.pair c k ∈ W) ∧
      ∀ i ∈ aleph1In V, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ B ↔ k ∈ apply T i := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hP := powersetIn_mem hω
  have hTV := hT
  have hTn := isFunction_of_isFunc hTf
  have hTa {i} (hi : i ∈ aleph1In V) : ZFSet.pair i (apply T i) ∈ T :=
    pair_apply_mem hTn ((dom_eq_of_isFunc hTf).symm ▸ hi)
  let B := ZFSet.pairSep (fun i k ↦ ∃ a ∈ powersetIn V ZFSet.omega.{u}, ZFSet.pair i a ∈ T ∧ k ∈ a)
    (aleph1In V) ZFSet.omega
  have hB : B ∈ V := pairSep_mem (by zfdef) h1 hω
  have hBi {i k} (hi : i ∈ aleph1In V) (hk : k ∈ ZFSet.omega) :
      ZFSet.pair i k ∈ B ↔ k ∈ apply T i := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, a, -, ha, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (apply_eq_of_mem hTn ha).symm ▸ h
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, hi, _, hk, rfl, _, apply_mem_codomain hTf hi,
        hTa hi, h⟩
  let A := ZFSet.pairSep (fun i k ↦ ZFSet.pair i k ∈ B ∧ ZFSet.pair (insert i i) k ∉ B)
    (aleph1In V) ZFSet.omega
  have hA : A ∈ V := pairSep_mem (by zfdef) h1 hω
  have hAi {i k} (h : ZFSet.pair i k ∈ A) : i ∈ aleph1In V ∧ k ∈ ZFSet.omega ∧
      ZFSet.pair i k ∈ B ∧ ZFSet.pair (insert i i) k ∉ B := by
    obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h₁, h₂, h⟩
  have hsucc {i} (hi : i ∈ aleph1In V) : insert i i ∈ aleph1In V := isLimitOrdinal_aleph1In.2.2 i hi
  have hω' {i} (hi : i ∈ aleph1In V) : apply T i ⊆ ZFSet.omega :=
    ((mem_powersetIn hω).mp (apply_mem_codomain hTf hi)).2
  have hprev {i j} (hi : i ∈ aleph1In V) (hj : j ∈ i) := (hstep i hi).2.2 j hj _
    (apply_mem_codomain hTf (ho.isTransitive _ hi hj))
    (mem_restrict.mpr ⟨hTa (ho.isTransitive _ hi hj), j, hj, _, rfl⟩)
  have hdec : ∀ i ∈ aleph1In V, ∀ j ∈ i, Ev fun k ↦ ZFSet.pair i k ∈ B → ZFSet.pair j k ∈ B := by
    intro i hi j hj
    obtain ⟨⟨m, hm, h⟩, -⟩ := hprev hi hj
    exact ⟨m, hm, fun k hk hmk hkB ↦ (hBi (ho.isTransitive _ hi hj) hk).mpr
      (h k ((hBi hi hk).mp hkB) hmk)⟩
  have hdense : ∀ i ∈ aleph1In V, ∀ c ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ∃ k ∈ ZFSet.omega.{u}, m ⊆ k ∧ ZFSet.pair i k ∈ A ∧ ZFSet.pair c k ∈ W := by
    intro i hi c hc m hm
    obtain ⟨k, hk, hmk, hkn, hkW⟩ := (hprev (hsucc hi) (ZFSet.mem_insert i i)).2 c hc m hm
    have hkω := hω' hi hk
    exact ⟨k, hkω, hmk, ZFSet.mem_pairSep.mpr ⟨i, hi, k, hkω, rfl, (hBi hi hkω).mpr hk,
      fun h ↦ hkn ((hBi (hsucc hi) hkω).mp h)⟩, hkW⟩
  refine ⟨B, hB, A, hA, ⟨hdec, fun i hi ↦ ⟨∅, ZFSet.omega_zero, fun k _ _ h ↦ (hAi h).2.2.1⟩,
    fun i hi j hj ↦ ?_, fun i hi m hm ↦ ?_, fun g hg hgf ↦ ?_⟩,
    hdense, fun i hi k hk ↦ hBi hi hk⟩
  · have hj1 := ho.isTransitive _ hi hj
    rcases (ho.mem (hsucc hj1)).mem_trichotomous (ho.mem hi) with h | h | h
    · obtain ⟨m, hm, h⟩ := hdec i hi _ h
      exact ⟨m, hm, fun k hk hmk hkA hkB ↦ (hAi hkA).2.2.2 (h k hk hmk hkB)⟩
    · exact ⟨∅, ZFSet.omega_zero, fun k _ _ hkA ↦ h ▸ (hAi hkA).2.2.2⟩
    · rcases ZFSet.mem_insert_iff.mp h with rfl | h
      · exact (ZFSet.mem_irrefl _ hj).elim
      · exact (ZFSet.mem_asymm hj h).elim
  · obtain ⟨k, hk, hmk, hkA, -⟩ := hdense i hi ∅ ZFSet.omega_zero m hm
    exact ⟨k, hk, hmk, hkA⟩
  · have hgF : g ∈ omegaFunsIn V := mem_omegaFunsIn.mpr ⟨hg, hgf⟩
    obtain ⟨i, hi, hig⟩ := hφs g hgF
    refine ⟨i, hi, ∅, ZFSet.omega_zero, fun x hx _ hxB y hy hyB hxy z hz hxz ↦ ?_⟩
    exact (hstep i hi).2.1 x ((hBi hi hx).mp hxB) y ((hBi hi hy).mp hyB) hxy z hz
      (hqi.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hx, hz⟩, g, hgF, hig, hxz⟩)

/-- The step of the recursion. -/
private def Joint (K P q W E ι : ZFSet.{u}) (φ : ℕ → ZFSet.{u}) (Φ : ZFSet.{u} → ZFSet.{u} → Prop)
    (α r v : ZFSet.{u}) : Prop :=
  ∃ y ∈ P, ∃ p ∈ P, v = ZFSet.pair y p ∧ (∃ g ∈ P, CodesAt P W E ι φ α r g ∧ Φ g p) ∧
    MarksAt φ p y ∧
    (∀ c ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ y, m ⊆ k ∧ ZFSet.pair c k ∈ K) ∧
    (∀ x ∈ y, ∀ z ∈ y, x ∈ z → ∀ w ∈ ZFSet.omega.{u},
      ZFSet.pair α (ZFSet.pair x w) ∈ q → w ∈ z) ∧
    ∀ β ∈ α, ∀ a ∈ P, ∀ p' ∈ P, ZFSet.pair β (ZFSet.pair a p') ∈ r →
      (∃ m ∈ ZFSet.omega.{u}, ∀ k ∈ y, m ⊆ k → k ∈ a) ∧
      ∀ c ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ a, m ⊆ k ∧ k ∉ y ∧ ZFSet.pair c k ∈ K

/-- The first components form a function, and they satisfy the condition for the tower. -/
private theorem fst_step {φ : ℕ → ZFSet.{u}} {Φ : ZFSet.{u} → ZFSet.{u} → Prop}
    {K P q W E ι α r : ZFSet.{u}}
    (hrf : ZFSet.IsFunc α (ZFSet.prod P P) r)
    (h : ∀ β ∈ α, Joint K P q W E ι φ Φ β (restrict r β) (apply r β)) :
    ZFSet.IsFunc α P (Fst P α r) ∧
      ∀ β ∈ α, Step K P q β (restrict (Fst P α r) β) (apply (Fst P α r) β) := by
  have hrn := isFunction_of_isFunc hrf
  have hra {β} (hβ : β ∈ α) : ZFSet.pair β (apply r β) ∈ r :=
    pair_apply_mem hrn ((dom_eq_of_isFunc hrf).symm ▸ hβ)
  have hf : ZFSet.IsFunc α P (Fst P α r) := by
    refine ⟨fun z hz ↦ ?_, fun β hβ ↦ ?_⟩
    · obtain ⟨β, hβ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hβ, hy⟩
    · obtain ⟨y, hy, p, hp, he, -⟩ := h β hβ
      refine ⟨y, mem_fst.mpr ⟨hβ, hy, p, hp, he ▸ hra hβ⟩, fun y' hy' ↦ ?_⟩
      obtain ⟨-, -, p', -, h'⟩ := mem_fst.mp hy'
      exact (ZFSet.pair_inj.mp ((apply_eq_of_mem hrn h').symm.trans he)).1
  refine ⟨hf, fun β hβ ↦ ?_⟩
  obtain ⟨y, hy, p, hp, he, -, -, h₁, h₂, h₃⟩ := h β hβ
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) (mem_fst.mpr ⟨hβ, hy, p, hp, he ▸ hra hβ⟩)]
  refine ⟨h₁, h₂, fun γ hγ a ha hγa ↦ ?_⟩
  obtain ⟨-, -, p', hp', h'⟩ := mem_fst.mp (pair_mem_restrict.mp hγa).1
  exact h₃ γ hγ a ha p' hp' (pair_mem_restrict.mpr ⟨h', hγ⟩)

/-- The step of the recursion is possible. -/
private theorem exists_joint {K q E ι α r : ZFSet.{u}} {φ : ℕ → ZFSet.{u}}
    {Φ : ZFSet.{u} → ZFSet.{u} → Prop} (hφ : ∀ i, Width V (part i) (φ i))
    (hΦ : ∀ G U : Set ℕ, G ∈ reals V → U ∈ reals V → (Φ (natSet G) (natSet U) ↔ IsStage G U))
    (hK : K ∈ V) (hKi : InfiniteRows K) (hq : q ∈ V) (hE : E ∈ V) (hι : ι ∈ V)
    (hqf : ∀ x ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, ∀ w ∈ ZFSet.omega.{u},
      ZFSet.pair α (ZFSet.pair x w) ∈ q → w = v)
    (hα : α ∈ aleph1In V) (hr : r ∈ V)
    (hrf : ZFSet.IsFunc α (ZFSet.prod (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega)) r)
    (hprev : ∀ β ∈ α, Joint K (powersetIn V ZFSet.omega) q (aleph1In V) E ι φ Φ β (restrict r β)
      (apply r β)) :
    ∃ v ∈ ZFSet.prod (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega),
      Joint K (powersetIn V ZFSet.omega) q (aleph1In V) E ι φ Φ α r v := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hP := powersetIn_mem hω
  have hαV := trans h1 hα
  have hreal {S : Set ℕ} (hS : S ∈ reals V) : natSet.{u} S ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hS, natSet_subset S⟩
  obtain ⟨hf, hs⟩ := fst_step hrf hprev
  obtain ⟨y, hy, hy₁, hy₂, hy₃⟩ := exists_step hK hKi hq hqf (ho.mem hα) hαV
    (isCountableIn_of_mem_aleph1In hα) (pairSep_mem (by zfdef) hαV hP) hf hs
  obtain ⟨hyV, hyω⟩ := (mem_powersetIn hω).mp hy
  obtain ⟨Y, rfl⟩ := exists_natSet hyω
  -- At the step `j` the mark is taken from the row of `K` given by the first component of `j`.
  obtain ⟨Z, hZ, hZi⟩ : ∃ Z ∈ reals V, ∀ j k : ℕ, Nat.pair j k ∈ Z ↔
      k ∈ Y ∧ ZFSet.pair (zfNat j.unpair.1) (zfNat k) ∈ K := by
    obtain ⟨ψ₀, hψ₀⟩ := CreatureQSet.exists_width_of_primrec (V := V)
      (f := fun n ↦ n.unpair.1.unpair.1) (Primrec.nat_iff.mp
        ((Primrec.fst.comp .unpair).comp (Primrec.fst.comp .unpair)))
    obtain ⟨ψ₁, hψ₁⟩ := CreatureQSet.exists_width_of_primrec (V := V)
      (f := fun n ↦ n.unpair.2) (Primrec.nat_iff.mp (Primrec.snd.comp .unpair))
    have h₀ := hψ₀.mem
    have h₁ := hψ₁.mem
    refine ⟨{n | _}, mem_reals (P := fun n ↦ ∃ c ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair n c ∈ ψ₀ ∧ ZFSet.pair n k ∈ ψ₁ ∧ k ∈ natSet Y ∧ ZFSet.pair c k ∈ K) (by zfdef)
      fun n ↦ Iff.rfl, fun j k ↦ ?_⟩
    simp only [Set.mem_ofPred_eq, exists_mem_omega, CreatureQSet.Width.pair_iff hψ₀,
      CreatureQSet.Width.pair_iff hψ₁, zfNat_mem_natSet]
    simp
  have hY (j m : ℕ) : ∃ k ∈ {k | Nat.pair j k ∈ Z}, m ≤ k := by
    obtain ⟨k, hk, hmk, hkK⟩ := hy₁ _ (zfNat_mem_omega j.unpair.1) _ (zfNat_mem_omega m)
    obtain ⟨-, k, hkY, rfl⟩ := ZFSet.mem_sep.mp hk
    exact ⟨k, (hZi j k).mpr ⟨hkY, hkK⟩, zfNat_subset_iff.mp hmk⟩
  have hφm (i) := (hφ i).mem
  have h0 := hφm 0; have h1' := hφm 1; have h2 := hφm 2; have h3 := hφm 3; have h4 := hφm 4
  obtain ⟨G, hG, hGc⟩ : ∃ G ∈ reals V, CodesAt (powersetIn V ZFSet.omega) (aleph1In V) E ι φ α r
      (natSet G) := by
    refine ⟨{n | _}, mem_reals (P := fun n ↦
      (ZFSet.pair n (zfNat 0) ∈ φ 0 ∧ ∃ x ∈ ZFSet.omega.{u}, ∃ n' ∈ ZFSet.omega.{u},
        ZFSet.pair n x ∈ φ 1 ∧ ZFSet.pair n n' ∈ φ 2 ∧ ∃ β ∈ α,
          ZFSet.pair α (ZFSet.pair x β) ∈ E ∧ ∃ a ∈ powersetIn V ZFSet.omega,
            ∃ u ∈ powersetIn V ZFSet.omega, ZFSet.pair β (ZFSet.pair a u) ∈ r ∧ n' ∈ u) ∨
      (ZFSet.pair n (zfNat 1) ∈ φ 0 ∧ ∃ x ∈ ZFSet.omega.{u}, ∃ w ∈ ZFSet.omega.{u},
        ZFSet.pair n x ∈ φ 3 ∧ ZFSet.pair n w ∈ φ 4 ∧ ∃ ξ ∈ aleph1In V,
          ZFSet.pair α (ZFSet.pair x ξ) ∈ E ∧ ∃ T ∈ powersetIn V ZFSet.omega,
            ZFSet.pair T ξ ∈ ι ∧ w ∈ T)) (by
        have hn (n : ℕ) : zfNat.{u} n ∈ V := trans hω (zfNat_mem_omega n)
        have hn0 := hn 0
        have hn1 := hn 1
        zfdef) fun n ↦ Iff.rfl, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact zfNat_mem_natSet
  obtain ⟨U, hU, hGU, hUY⟩ := exists_isStage hG hZ hY
  have hMY : natSet.{u} (marks U) ⊆ natSet Y := fun z hz ↦ by
    obtain ⟨-, m, ⟨j, v, hv, rfl⟩, rfl⟩ := ZFSet.mem_sep.mp hz
    exact zfNat_mem_natSet.mpr ((hZi _ _).mp (hUY j v hv)).1
  have hdense {c} (hc : c ∈ ZFSet.omega.{u}) (m : ℕ) :
      ∃ k ∈ marks U, m ≤ k ∧ ZFSet.pair c (zfNat k) ∈ K := by
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    obtain ⟨num, bd, hU, h0, hs⟩ := hGU.exists_line
    have hmono : StrictMono num := strictMono_nat_of_lt_succ fun j ↦ by
      refine lt_trans ?_ (hs j).lt_mark
      cases j with
      | zero => exact h0.choose_spec.lt_bound
      | succ j => exact (hs j).lt_bound
    have hrow := (hU (Nat.pair c m) _).mpr rfl
    have hK := ((hZi _ _).mp (hUY _ _ hrow)).2
    simp only [Nat.unpair_pair] at hK
    exact ⟨_, ⟨_, _, hrow, by simp⟩, (Nat.right_le_pair c m).trans hmono.le_apply, hK⟩
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hreal (marks_mem hU), hreal hU⟩, _, hreal (marks_mem hU), _,
    hreal hU, rfl, ⟨_, hreal hG, hGc, (hΦ G U hG hU).mpr hGU⟩,
    (marksAt_iff hφ).mpr fun m ↦ zfNat_mem_natSet, fun c hc m hm ↦ ?_,
    fun x hx w hw ↦ hy₂ x (hMY hx) w (hMY hw), fun β hβ a ha p' hp' h ↦ ?_⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨k, hk, hmk, hkK⟩ := hdense hc m
    exact ⟨_, zfNat_mem_natSet.mpr hk, zfNat_subset_iff.mpr hmk, hkK⟩
  · obtain ⟨⟨m, hm, h₁⟩, h₂⟩ := hy₃ β hβ a ha (mem_fst.mpr ⟨hβ, ha, p', hp', h⟩)
    refine ⟨⟨m, hm, fun k hk ↦ h₁ k (hMY hk)⟩, fun c hc m hm ↦ ?_⟩
    obtain ⟨k, hk, hmk, hky, hkK⟩ := h₂ c hc m hm
    exact ⟨k, hk, hmk, fun h ↦ hky (hMY h), hkK⟩

/-- Under the continuum hypothesis there is a system whose marks form a tower such that the
differences meet each row of `K` infinitely often. -/
theorem exists_denseSystem (hCH : CHIn V) {K : ZFSet.{u}} (hK : K ∈ V) (hKi : InfiniteRows K) :
    ∃ E ι C B A e G U, System V E ι C B G U ∧ Setting V B A e ∅ ∧
      ∀ i ∈ aleph1In V, ∀ c ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
        ∃ k ∈ ZFSet.omega.{u}, m ⊆ k ∧ ZFSet.pair i k ∈ A ∧ ZFSet.pair c k ∈ K := by
  have hω := omega_mem (M := V)
  have hP := powersetIn_mem hω
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hF := omegaFunsIn_mem (M := V)
  have hωω₁ := prod_mem hω h1
  have hPX := powersetIn_mem hωω₁
  have hid : ZFSet.prod ZFSet.omega.{u} {∅} ∈ omegaFunsIn V := by
    refine mem_omegaFunsIn.mpr ⟨prod_mem hω (singleton_mem (empty_mem V)), fun z hz ↦ ?_,
      fun a ha ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩,
        fun b hb ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ ZFSet.omega_zero⟩
  obtain ⟨χ, hχ, hχf, hχs⟩ := hasSurjectionIn_of_hasInjectionIn hF h1 hid
    (hasInjectionIn_trans hF hP h1 (rnd_hasInjectionIn_omegaFunsIn_powerset (M := V)) hCH)
  let q := ZFSet.pairSep (fun α z ↦ ∃ g ∈ omegaFunsIn V, ZFSet.pair α g ∈ χ ∧ z ∈ g)
    (aleph1In V) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hq : q ∈ V := pairSep_mem (by zfdef) h1 (prod_mem hω hω)
  have hqi {α x w} : ZFSet.pair α (ZFSet.pair x w) ∈ q ↔ α ∈ aleph1In V ∧
      ZFSet.pair x w ∈ ZFSet.prod ZFSet.omega ZFSet.omega ∧
        ∃ g ∈ omegaFunsIn V, ZFSet.pair α g ∈ χ ∧ ZFSet.pair x w ∈ g :=
    pair_mem_pairSep.trans (by rw [ZFSet.pair_mem_prod, and_assoc])
  have hχn := isFunction_of_isFunc hχf
  obtain ⟨ι, hι, hιi⟩ := hCH
  obtain ⟨E, hE, hEe, hEu⟩ := exists_enumeration (V := V)
  choose φ hφ using fun i ↦ CreatureQSet.exists_width_of_primrec (V := V) (primrec_part i)
  obtain ⟨Φ, hΦd, hΦ⟩ := definable_isStage (V := V)
  have hφm (i) := (hφ i).mem
  have hp0 := hφm 0; have hp1 := hφm 1; have hp2 := hφm 2; have hp3 := hφm 3
  have hp4 := hφm 4; have hp5 := hφm 5
  have hn0 : zfNat.{u} 0 ∈ V := trans hω (zfNat_mem_omega 0)
  have hn1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have h0P : ∅ ∈ powersetIn V ZFSet.omega.{u} :=
    (mem_powersetIn hω).mpr ⟨empty_mem V, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨R, hR, hstep⟩ := exists_ord_seq_of_step h1 ho (prod_mem hP hP)
    (ZFSet.pair_mem_prod.mpr ⟨h0P, h0P⟩)
    (Step := Joint K (powersetIn V ZFSet.omega) q (aleph1In V) E ι φ Φ)
    (by unfold Joint CodesAt MarksAt; zfdef [hΦd])
    fun α hα r hr hrf hprev ↦ exists_joint hφ hΦ hK hKi hq hE hι (fun x hx ↦ by
      have hg := (mem_omegaFunsIn.mp (apply_mem_codomain hχf hα)).2
      refine ⟨_, apply_mem_codomain hg hx, fun w _ hw ↦ ?_⟩
      obtain ⟨-, -, g, -, hαg, hxw⟩ := hqi.mp hw
      rw [apply_eq_of_mem hχn hαg]
      rw [apply_eq_of_mem hχn hαg] at hg
      exact (apply_eq_of_mem (isFunction_of_isFunc hg) hxw).symm) hα hr hrf hprev
  obtain ⟨hRV, hRf⟩ := (mem_funsIn h1 (prod_mem hP hP)).mp hR
  have hRn := isFunction_of_isFunc hRf
  obtain ⟨hTf, hT⟩ := fst_step hRf hstep
  have hRa {α} (hα : α ∈ aleph1In V) : ZFSet.pair α (apply R α) ∈ R :=
    pair_apply_mem hRn ((dom_eq_of_isFunc hRf).symm ▸ hα)
  obtain ⟨B, hB, A, hA, htower, hdense, hBT⟩ := exists_isTower_of_steps
    (pairSep_mem (by zfdef) h1 hP) hTf hχs hqi hT
  have key : ∀ α ∈ aleph1In V, ∃ G U : Set ℕ, G ∈ reals V ∧ U ∈ reals V ∧ IsStage G U ∧
      CodesAt (powersetIn V ZFSet.omega) (aleph1In V) E ι φ α (restrict R α) (natSet G) ∧
      ∃ y ∈ powersetIn V ZFSet.omega, apply R α = ZFSet.pair y (natSet U) ∧
        ∀ m : ℕ, zfNat m ∈ y ↔ m ∈ marks U := fun α hα ↦ by
    obtain ⟨y, hy, p, hp, he, ⟨g, hg, hgc, hgp⟩, hm, -⟩ := hstep α hα
    obtain ⟨hpV, hpω⟩ := (mem_powersetIn hω).mp hp
    obtain ⟨hgV, hgω⟩ := (mem_powersetIn hω).mp hg
    obtain ⟨U, rfl⟩ := exists_natSet hpω
    obtain ⟨G, rfl⟩ := exists_natSet hgω
    exact ⟨G, U, hgV, hpV, (hΦ G U hgV hpV).mp hgp, hgc, y, hy, he, (marksAt_iff hφ).mp hm⟩
  choose! G U hG hU hGU hGc y hy hRy hym using key
  have hUP {α} (hα : α ∈ aleph1In V) : natSet (U α) ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hU α hα, natSet_subset _⟩
  have hRU {α a u n} (hα : α ∈ aleph1In V) (h : ZFSet.pair α (ZFSet.pair a u) ∈ R) :
      zfNat n ∈ u ↔ n ∈ U α := by
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp ((apply_eq_of_mem hRn h).symm.trans (hRy α hα))
    exact zfNat_mem_natSet
  let C := ZFSet.pairSep (fun b s ↦ ∃ β ∈ aleph1In V, ∃ i ∈ ZFSet.omega.{u}, b = ZFSet.pair β i ∧
    ∃ a ∈ powersetIn V ZFSet.omega, ∃ u ∈ powersetIn V ZFSet.omega,
      ZFSet.pair β (ZFSet.pair a u) ∈ R ∧ ∃ n ∈ ZFSet.omega.{u}, n ∈ u ∧
        ZFSet.pair n (zfNat 1) ∈ φ 0 ∧ ZFSet.pair n i ∈ φ 3 ∧ ZFSet.pair n s ∈ φ 4)
    (ZFSet.prod (aleph1In V) ZFSet.omega) ZFSet.omega
  have hC : C ∈ V := pairSep_mem (by zfdef) (prod_mem h1 hω) hω
  obtain ⟨e, he, he'⟩ := exists_isCode (V := V)
  refine ⟨E, ι, C, B, A, e, G, U, ⟨hE, hι, hC, fun z hz ↦ ?_, hEe, hEu, hιi,
    fun α hα ↦ ⟨hG α hα, hU α hα, hGU α hα⟩, fun α hα i s ↦ ?_, fun α hα j s ↦ ?_,
    fun α hα n w ↦ ?_, fun α hα k ↦ ?_⟩, ⟨hB, hA, he, empty_mem V, he', htower⟩, hdense⟩
  · obtain ⟨b, hb, s, hs, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hb, hs⟩
  · refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨-, β, hβ, i', -, he, a, -, u, -, hu, n, hn, hnu, h0, h3, h4⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [part_iff hφ] at h0 h3 h4
      rw [hRU hα hu] at hnu
      simp only [part] at h0 h3 h4
      rw [InRow, h3, h4, h0, Nat.pair_unpair, Nat.pair_unpair]
      exact hnu
    · refine ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, zfNat_mem_omega i⟩,
        zfNat_mem_omega s⟩, α, hα, _, zfNat_mem_omega i, rfl, y α, hy α hα, _, hUP hα,
        hRy α hα ▸ hRa hα, _, zfNat_mem_omega _, zfNat_mem_natSet.mpr h, ?_, ?_, ?_⟩ <;>
      · rw [part_iff hφ]
        simp [part]
  · refine ((codesAt_rows hφ (hGc α hα)).1 j s).trans
      (exists_congr fun β ↦ and_congr_right fun hβ ↦ and_congr_right fun _ ↦ ?_)
    have hβ1 := ho.isTransitive _ hα hβ
    constructor
    · rintro ⟨a, -, u, -, h, hu⟩
      exact (hRU hβ1 (pair_mem_restrict.mp h).1).mp hu
    · exact fun h ↦ ⟨y β, hy β hβ1, _, hUP hβ1, pair_mem_restrict.mpr
        ⟨hRy β hβ1 ▸ hRa hβ1, hβ⟩, zfNat_mem_natSet.mpr h⟩
  · refine ((codesAt_rows hφ (hGc α hα)).2 n w).trans ⟨?_, ?_⟩
    · rintro ⟨ξ, -, hξ, T, -, h⟩
      exact ⟨ξ, hξ, T, h⟩
    · rintro ⟨ξ, hξ, T, hT, hw⟩
      obtain ⟨hTP, hξ1⟩ := ZFSet.pair_mem_prod.mp (hιi.1.1 hT)
      exact ⟨ξ, hξ1, hξ, T, hTP, hT, hw⟩
  · refine (hBT α hα _ (zfNat_mem_omega k)).trans (Iff.trans ?_ (hym α hα k))
    change zfNat k ∈ apply (Fst (powersetIn V ZFSet.omega) (aleph1In V) R) α ↔ _
    rw [apply_eq_of_mem (isFunction_of_isFunc hTf)
      (mem_fst.mpr ⟨hα, hy α hα, _, hUP hα, hRy α hα ▸ hRa hα⟩)]

/-- A system and a tower formed by its marks give good lines. -/
theorem exists_lines_of_system {E ι C B A e : ZFSet.{u}} {G U : ZFSet.{u} → Set ℕ}
    (h : System V E ι C B G U) (hs : Setting V B A e ∅) : ∃ X, Lines V C B A e X := by
  have h1 := aleph1In_mem (M := V)
  have hp (W : Set ZFSet.{u}) [TransitiveModel W] {θ N x y : ZFSet.{u}} (hm : Model W θ N)
      (h : ZFSet.pair x y ∈ N) := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  refine ⟨ZFSet.pair (ZFSet.pair primSet ι) (ZFSet.pair (ZFSet.pair (aleph1In V) C)
    (ZFSet.pair (ZFSet.pair (Index V) B) (ZFSet.pair A (ZFSet.pair e rndBinSeqs)))), h.memC,
    pair_mem (pair_mem primSet_mem h.memι) (pair_mem (pair_mem h1 h.memC)
      (pair_mem (pair_mem (prod_mem h1 omega_mem) hs.memB)
        (pair_mem hs.memA (pair_mem hs.meme rndBinSeqs_mem)))), h.isDisjoint, hs,
    fun θ N hm hX ↦ ?_, fun W _ θ N hm hX ↦ ?_⟩
  · obtain ⟨h₁, h₂⟩ := hp V hm hX
    obtain ⟨hprim, hι⟩ := hp V hm h₁
    obtain ⟨h₃, h₄⟩ := hp V hm h₂
    obtain ⟨h1N, hC⟩ := hp V hm h₃
    obtain ⟨hΩ, hB⟩ := hp V hm (hp V hm h₄).1
    obtain ⟨ℓ, hℓ, hk⟩ := h.exists_isGoodLine hm hι h1N
    exact ⟨⟨hm, hprim⟩, hC, hΩ, hB, ℓ,
      ⟨hℓ.idx, hℓ.steep, hℓ.arith, hℓ.mono, fun j ↦ (hℓ.bound j).2, hk⟩, hℓ.fast, hℓ.covers⟩
  · obtain ⟨hA, h₁⟩ := hp W hm.model (hp W hm.model (hp W hm.model hX).2).2 |>.2 |> hp W hm.model
    exact ⟨hA, hp W hm.model h₁⟩

/-- **The branching tower of marks.** Under the continuum hypothesis there are a tower and a family
with good lines such that the rows of `A` are separated by a countable family of sets. -/
theorem exists_branchingLines (hCH : CHIn V) :
    ∃ C B A e X P, Lines V C B A e X ∧ P ∈ V ∧ Separated (aleph1In V) A P := by
  obtain ⟨g, W, hWV, hW, hWi⟩ := exists_isCones (V := V)
  obtain ⟨E, ι, C, B, A, e, G, U, h, hs, hdense⟩ := exists_denseSystem hCH hWV hWi
  obtain ⟨A', hA', -, hT, hsep⟩ := exists_separated hW hs.memA hs.tower hdense
  obtain ⟨X, hX⟩ := exists_lines_of_system h ⟨hs.memB, hA', hs.meme, hs.memY, hs.code, hT⟩
  exact ⟨C, B, A', e, X, W, hX, hWV, hsep⟩

end TopologyByExample.Forcing.BranchingTower

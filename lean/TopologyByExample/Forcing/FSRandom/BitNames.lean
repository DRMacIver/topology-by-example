/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.Spec
public import TopologyByExample.Forcing.Random.TreeEstimates
import TopologyByExample.Forcing.Definability.Choice

/-!
# Names deciding individual bits in a random iteration

At each stage use its enumeration of tree names to find an index for each single-bit
cylinder. The table of indices for all stages, digits and values is in the ground model.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) separated the argument and applied the
common tree measure under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Constant `fsRndTreeNames`-name for a ground-model subset `T ⊆ rndBinSeqs`: maps `s ∈ T` to
`{∅}` and `s ∉ T` to `∅`. This name belongs to `fsRndTreeNames M α` for every `α ∈ M`. -/
def fsRndConstName (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ s ∈ rndBinSeqs.{u},
      (s ∈ T ∧ pr = ZFSet.pair s {(∅ : ZFSet.{u})}) ∨ (s ∉ T ∧ pr = ZFSet.pair s ∅))
    (ZFSet.prod rndBinSeqs.{u} (insert (∅ : ZFSet.{u}) {({(∅ : ZFSet.{u})} : ZFSet.{u})}))

/-- `fsRndConstName T ∈ fsRndTreeNames M α` for every `T ∈ M` and `α ∈ M`. -/
theorem fsRndConstName_mem_treeNames {α T : ZFSet.{u}} (hαM : α ∈ M) (hTM : T ∈ M) :
    fsRndConstName T ∈ fsRndTreeNames M α := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hS0M : ({(∅ : ZFSet.{u})} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  have hPair0 : insert (∅ : ZFSet.{u}) {({(∅ : ZFSet.{u})} : ZFSet.{u})} ∈ M :=
    TransitiveModel.insert_mem h0M (TransitiveModel.singleton_mem hS0M)
  have hPαM : fsDomain M α ∈ M := fsDomain_mem hαM
  have hNameM : fsRndConstName T ∈ M := by
    exact TransitiveModel.sep_mem_of_definable (by zfdef) (TransitiveModel.prod_mem hB hPair0)
  have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M α) :=
    (mem_cntSubsetsIn hPαM).mpr ⟨h0M, ZFSet.empty_subset _,
      isCountableIn_of_isFiniteIn h0M isFiniteIn_empty⟩
  have hS0Cnt : ({(∅ : ZFSet.{u})} : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M α) :=
    (mem_cntSubsetsIn hPαM).mpr
      ⟨hS0M, fun _ hz => ZFSet.mem_singleton.mp hz ▸ empty_mem_fsDomain hαM,
       isCountableIn_of_isFiniteIn hS0M (isFiniteIn_insert h0M h0M isFiniteIn_empty)⟩
  refine (TransitiveModel.mem_funsIn hB (cntSubsetsIn_mem hPαM)).mpr ⟨hNameM, fun pr hpr => ?_,
    fun s hsB => ?_⟩
  · obtain ⟨_, s, hsB, ⟨_, rfl⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hpr
    · exact ZFSet.pair_mem_prod.mpr ⟨hsB, hS0Cnt⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨hsB, h0Cnt⟩
  · by_cases hsT : s ∈ T
    · refine ⟨{(∅ : ZFSet.{u})}, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hsB, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)⟩,
          s, hsB, Or.inl ⟨hsT, rfl⟩⟩, fun A hA => ?_⟩
      obtain ⟨_, s', _, ⟨_, hp⟩ | ⟨hNot, hp⟩⟩ := ZFSet.mem_sep.mp hA
      · exact (ZFSet.pair_inj.mp hp).2
      · exact (hNot ((ZFSet.pair_inj.mp hp).1 ▸ hsT)).elim
    · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, ZFSet.mem_insert _ _⟩,
          s, hsB, Or.inr ⟨hsT, rfl⟩⟩, fun A hA => ?_⟩
      obtain ⟨_, s', _, ⟨hIn, hp⟩ | ⟨_, hp⟩⟩ := ZFSet.mem_sep.mp hA
      · exact (hsT ((ZFSet.pair_inj.mp hp).1 ▸ hIn)).elim
      · exact (ZFSet.pair_inj.mp hp).2

/-- Evaluating `fsRndConstName T` with any `GSet` containing `∅` yields `T`. -/
theorem fsRndEvalTree_constName {T GSet : ZFSet.{u}} (hTSub : T ⊆ rndBinSeqs.{u})
    (h0G : (∅ : ZFSet.{u}) ∈ GSet) :
    fsRndEvalTree (fsRndConstName T) GSet = T := by
  have hFunc : IsFunction (fsRndConstName T) := by
    refine ⟨fun z hz => by
        obtain ⟨_, s, _, ⟨_, rfl⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hz
        · exact ⟨s, {∅}, rfl⟩
        · exact ⟨s, ∅, rfl⟩,
      fun s y₁ y₂ h1 h2 => ?_⟩
    obtain ⟨_, s₁, _, ⟨h1T, hp1⟩ | ⟨h1N, hp1⟩⟩ := ZFSet.mem_sep.mp h1 <;>
      obtain ⟨_, s₂, _, ⟨h2T, hp2⟩ | ⟨h2N, hp2⟩⟩ := ZFSet.mem_sep.mp h2
    · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp2; rfl
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨hEq, _⟩ := ZFSet.pair_inj.mp hp2
      exact (h2N (hEq ▸ h1T)).elim
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨hEq, _⟩ := ZFSet.pair_inj.mp hp2
      exact (h1N (hEq ▸ h2T)).elim
    · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp2; rfl
  ext s; rw [mem_fsRndEvalTree]
  constructor
  · rintro ⟨hsB, t, htApp, _⟩
    by_contra hsN
    have hMem : ZFSet.pair s ∅ ∈ fsRndConstName T := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, ZFSet.mem_insert _ _⟩, s, hsB, Or.inr ⟨hsN, rfl⟩⟩
    rw [apply_eq_of_mem hFunc hMem] at htApp
    exact ZFSet.notMem_empty _ htApp
  · intro hsT
    have hsB := hTSub hsT
    have hMem : ZFSet.pair s {(∅ : ZFSet.{u})} ∈ fsRndConstName T := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)⟩,
       s, hsB, Or.inl ⟨hsT, rfl⟩⟩
    rw [apply_eq_of_mem hFunc hMem]
    exact ⟨hsB, ∅, ZFSet.mem_singleton.mpr rfl, h0G⟩

/-- Given a coherent stage-enumeration book `eBook ∈ M`, select inside `M` a uniform index map
`bitIdx : ω₂^M × (ω × 2) → ω₁^M` assigning to each `(α, (n, b))` a nonzero index `ξ ∈ ω₁^M`
for `fsRndConstName (rndBitTree n b)` in `apply eBook α`. -/
theorem exists_fsRndBitIdx {book eBook : ZFSet.{u}}
    (heBookM : eBook ∈ M)
    (_heBookFunc : ZFSet.IsFunc (aleph2In M)
      (TransitiveModel.funsIn M (aleph1In M) (fsRndTreeNames M (aleph2In M))) eBook)
    (hAllStageWith : ∀ α ∈ aleph2In M,
      FSRandomStageWith M α (fsIterLe M book α) (apply book α) (apply eBook α)) :
    ∃ bitIdx ∈ M,
      ZFSet.IsFunc (ZFSet.prod (aleph2In M) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
        (aleph1In M) bitIdx ∧
      ∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
        let ξ := apply bitIdx (ZFSet.pair α (ZFSet.pair n b))
        ξ ∈ aleph1In M ∧ ξ ≠ ∅ ∧
          ZFSet.pair ξ (fsRndConstName (rndBitTree n b)) ∈ apply eBook α := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hWM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hTwoM : zfNat.{u} 2 ∈ M := TransitiveModel.trans hWM (zfNat_mem_omega 2)
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let R (x ξ : ZFSet.{u}) := ∃ α ∈ aleph2In M, ∃ n ∈ ZFSet.omega, ∃ b ∈ zfNat 2,
    x = ZFSet.pair α (ZFSet.pair n b) ∧ ξ ≠ ∅ ∧
      ZFSet.pair ξ (fsRndConstName (rndBitTree n b)) ∈ apply eBook α
  have hd : Definable2 M R := by
    unfold R fsRndConstName rndBitTree
    zfdef
  have hdom := TransitiveModel.prod_mem h2M (TransitiveModel.prod_mem hWM hTwoM)
  have he : ∀ x ∈ ZFSet.prod (aleph2In M) (ZFSet.prod ZFSet.omega (zfNat 2)),
      ∃ ξ ∈ aleph1In M, R x ξ := by
    intro x hx
    obtain ⟨α, hα, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
    have hT := rndBitTree_mem (TransitiveModel.trans hWM hn) (TransitiveModel.trans hTwoM hb)
    obtain ⟨ξ, hξ, hne, hpair⟩ := (hAllStageWith α hα).2.2.2.1 _
      (fsRndConstName_mem_treeNames (TransitiveModel.trans h2M hα) hT)
    exact ⟨ξ, hξ, α, hα, n, hn, b, hb, rfl, hne, hpair⟩
  obtain ⟨f, hf, hff, hs⟩ := exists_selector_of_definable hdom h1M hd he
  refine ⟨f, hf, hff, fun α hα n hn b hb ↦ ?_⟩
  have hx := ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.pair_mem_prod.mpr ⟨hn, hb⟩⟩
  obtain ⟨α', _, n', _, b', _, heq, hne, hpair⟩ := hs _ hx
  obtain ⟨rfl, hp⟩ := ZFSet.pair_inj.mp heq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact ⟨apply_mem_codomain hff hx, hne, hpair⟩

/-- Evaluating `fsRndEffTree (apply eBook α) GSet (bitIdx(α, (n, b)))` yields `rndBitTree n b`
whenever `∅ ∈ GSet`. -/
theorem fsRndEffTree_bitIdx {book eBook bitIdx α n b GSet : ZFSet.{u}}
    (hα2 : α ∈ aleph2In M) (hnW : n ∈ ZFSet.omega.{u}) (hb2 : b ∈ zfNat.{u} 2)
    (hAllStageWith : ∀ α ∈ aleph2In M,
      FSRandomStageWith M α (fsIterLe M book α) (apply book α) (apply eBook α))
    (hBitSpec : ∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair α (ZFSet.pair n b))
      ξ ∈ aleph1In M ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (rndBitTree n b)) ∈ apply eBook α)
    (h0G : (∅ : ZFSet.{u}) ∈ GSet) :
    fsRndEffTree (apply eBook α) GSet (apply bitIdx (ZFSet.pair α (ZFSet.pair n b))) =
      rndBitTree n b := by
  obtain ⟨hξ1, hne, hPair⟩ := hBitSpec α hα2 n hnW b hb2
  have heFunc := (hAllStageWith α hα2).2.2.1
  have hApp : apply (apply eBook α) (apply bitIdx (ZFSet.pair α (ZFSet.pair n b))) =
      fsRndConstName (rndBitTree n b) :=
    apply_eq_of_mem (isFunction_of_isFunc heFunc) hPair
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
  have hPr := rndBitTree_isPrunedTree k hb2
  have hPos : 0 < rndMeas (rndBitTree (zfNat.{u} k) b) := by
    rw [rndMeas_rndBitTree k hb2]; positivity
  unfold fsRndEffTree
  rw [hApp, fsRndEvalTree_constName hPr.1.1 h0G]
  simp only [hne, hPr, hPos, ne_eq, not_false_eq_true, and_self, ↓reduceIte]

end TopologyByExample.Forcing

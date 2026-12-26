/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.IterationModels
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.DiamondModels.SacksSplit
public import TopologyByExample.Forcing.FanGuessing.Labels
public import TopologyByExample.Forcing.TreeNormality.Extension
public import TopologyByExample.Forcing.FanGuessing.Predictive
public import TopologyByExample.Forcing.FanGuessing.SacksReading
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.DiamondModels.Category
import TopologyByExample.Forcing.DiamondModels.SouslinStep
import TopologyByExample.Forcing.FanGuessing.Iteration
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Localization
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeNormality.Iterations
import TopologyByExample.Forcing.FanGuessing.CollapseStep
import TopologyByExample.Forcing.FanGuessing.IterationStep
import all TopologyByExample.Forcing.DiamondModels.SacksSplit
import all TopologyByExample.Forcing.JointProfiles.IterationPower

/-!
# The fan guessing principle with the profile of the Sacks model

A coordinate of a generic filter for the iteration of Sacks forcing gives a binary sequence, from
which we read a function by means of blocks. For a given countable ordinal `ζ` we find a binary
sequence of the ground model such that the ordinal which is read from the sum of the two sequences
is `ζ`: first we make the function agree at some number with each function on the list up to `ζ`,
and then we change its value at zero by a change of finitely many bits. So the Sacks model is a
predictive extension of its ground model, and it satisfies the fan guessing principle. This remains
true after forcing with a Souslin tree. We realise the principle together with the full profile of
the Sacks model with a Souslin tree. The parameter `power` says whether `2^ℵ₁ > 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel PPointLimit LaverHitting.Successor Unpredictable Runs ProperIteration
open UniverseProfile DiamondModels CoherentNormality PartitionForcing ProperPreservation
open _root_.TopologyByExample.Forcing.SplittingColumns

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- The sum of the binary sequence `x` and the one given by `c`. -/
private noncomputable def add (x : ℕ → Bool) (c : ZFSet.{u}) (j : ℕ) : Bool :=
  open scoped Classical in xor (x j) (decide (ZFSet.pair (zfNat j) (zfNat 1) ∈ c))

private theorem add_eq_iff {x : ℕ → Bool} {c : ZFSet.{u}} {j : ℕ} :
    add x c j = x j ↔ ¬ ZFSet.pair (zfNat j) (zfNat 1) ∈ c := by
  by_cases h : ZFSet.pair (zfNat j) (zfNat 1) ∈ c <;> cases hx : x j <;> simp [add, h, hx]

/-- The bits which arise from the sequence `s` of exchanges. -/
private def Sums (y x s : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega, ∀ b ∈ zfNat 2, ZFSet.pair j b ∈ y → ∃ v ∈ ZFSet.omega, ZFSet.pair j v ∈ s ∧
    ∃ b' ∈ zfNat 2, ZFSet.pair j b' ∈ x ∧ (v = zfNat 1 ∧ ¬ b = b' ∨ ¬ v = zfNat 1 ∧ b = b')

private theorem Sums.bits {y X s c : ZFSet.{u}} {x : ℕ → Bool} (h : Sums y X s)
    (hX : ∀ j b, Bits X j b ↔ b = x j) (hs : s ⊆ c) (hc : IsFunction c) {j : ℕ} {b : Bool}
    (hb : Bits y j b) : add x c j = b := by
  obtain ⟨v, -, hv, b', hb', hx, h'⟩ := h _ (zfNat_mem_omega j) _ (bitSet_mem b) hb
  obtain ⟨b', rfl⟩ := exists_bitSet hb'
  obtain rfl := (hX _ _).mp hx
  rw [bitSet_inj] at h'
  rcases h' with ⟨rfl, h'⟩ | ⟨hv1, rfl⟩
  · have h1 := mt (add_eq_iff (x := x)).mp (not_not_intro (hs hv))
    cases hb : b <;> cases hx : x j <;> cases ha : add x c j <;> simp_all
  · exact add_eq_iff.mpr fun h ↦ hv1 (hc.2 _ _ _ (hs hv) h)

/-- The generic sequence belongs to the last model. -/
private theorem exists_bits_mem (hG : IsGeneric (sacksIterPoset M) G) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M.carrier) {V : CTM.{u}}
    (hgen : IsGeneric (sacksPoset V.carrier) (coord G γ)) {x : ℕ → Bool}
    (hx : Decides (coord G γ) x) :
    ∃ X ∈ (M.extend _ hG).carrier, ∀ j b, Bits X j b ↔ b = x j := by
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2w := zfNat_mem_omega.{u} 2
  have h2 := trans hw h2w
  have hγM := trans aleph2In_mem hγ
  have he : ({ZFSet.pair ∅ γ} : ZFSet.{u}) ∈ M.carrier :=
    singleton_mem (pair_mem (empty_mem _) hγM)
  obtain ⟨ν, hν, hνn, hg⟩ := exists_colouring_name (hb := hκ) (W := {∅}) subsetsOf_sacks
    rndBinSeqs_mem showsValue_mem he ⟨fun z hz ↦ by
      obtain rfl := ZFSet.mem_singleton.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hγ⟩, fun a ha ↦ by
      obtain rfl := ZFSet.mem_singleton.mp ha
      exact ⟨γ, ZFSet.mem_singleton.mpr rfl, fun d hd ↦
        (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hd)).2⟩⟩
  have hg := hg G hG ∅ γ (ZFSet.mem_singleton.mpr rfl)
  let W := M.extend _ hG
  have hgW : val G ν ∈ W.carrier := ⟨ν, hν, hνn, rfl⟩
  have hMW : M.carrier ⊆ W.carrier := subset_genericExtension _ hG.one_mem
  generalize val G ν = g at hg hgW
  have hwW := hMW hw
  have h2W := hMW h2
  have h0W := empty_mem W.carrier
  refine ⟨ZFSet.pairSep (fun j b ↦ ZFSet.pair ∅ (ZFSet.pair j b) ∈ g) ZFSet.omega (zfNat 2),
    pairSep_mem (by zfdef) hwW h2W, fun j b ↦ ?_⟩
  have hbw (b : Bool) : bitSet.{u} b ∈ ZFSet.omega :=
    isOrdinal_omega.isTransitive _ h2w (bitSet_mem b)
  have hxr : DiamondModels.Reads showsValue (coord G γ) (zfNat j) (bitSet (x j)) := by
    obtain ⟨T, hT, hTx⟩ := hx (j + 1)
    have hTs := mem_sacksP.mp (hgen.subset hT)
    refine ⟨T, hT, fun t ht k hk hs ↦ ?_⟩
    have hs := (tr_showsValue (hTs.subset_finSeqs ht) (zfNat_mem_omega j) hk).mp hs
    obtain ⟨_, -, htF⟩ := mem_finSeqs.mp (hTs.2.1 ht)
    obtain ⟨b, rfl⟩ := exists_bitSet (ZFSet.pair_mem_prod.mp (htF.1 hs)).2
    exact congrArg _ (hTx t ht j (Nat.lt_succ_self j) b hs)
  have h : Bits (ZFSet.pairSep (fun j b ↦ ZFSet.pair ∅ (ZFSet.pair j b) ∈ g) ZFSet.omega
      (zfNat 2)) j b ↔ DiamondModels.Reads showsValue (coord G γ) (zfNat j) (bitSet b) := by
    rw [← hg _ (zfNat_mem_omega j) _ (hbw b), Bits, ZFSet.mem_pairSep]
    constructor
    · rintro ⟨j', -, b', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ⟨_, zfNat_mem_omega j, _, bitSet_mem b, rfl, h⟩
  rw [h]
  refine ⟨fun h ↦ ?_, fun h ↦ h ▸ hxr⟩
  obtain ⟨l, -, -, hu⟩ := reads_sacks isReading_showsValue showsValue_mem hgen
    (zfNat_mem_omega j)
  exact bitSet_inj.mp ((hu _ (hbw b) h).trans (hu _ (hbw _) hxr).symm)

/-- A change of finitely many bits of the sum is given by a sequence of the ground model. -/
private theorem exists_exchange {c : ZFSet.{u}} (hc : c ∈ M.carrier) {x y : ℕ → Bool} {N : ℕ}
    (hyN : ∀ j ≥ N, y j = add x c j) :
    ∃ d ∈ M.carrier, ∀ j, y j = x j ↔ ¬ ZFSet.pair (zfNat j) (zfNat 1) ∈ d := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 := trans hw (zfNat_mem_omega.{u} 1)
  let z := ZFSet.sep (fun j ↦ ∃ i : ℕ, j = zfNat i ∧ y i ≠ x i) (zfNat.{u} N)
  have hz : z ∈ M.carrier := trans fins_mem (mem_fins (zfNat_mem_omega N) ZFSet.sep_subset)
  have hNM := trans hw (zfNat_mem_omega N)
  let d := ZFSet.pairSep (fun j b ↦ b = zfNat 1 ∧
    (j ∈ z ∨ ¬ j ∈ zfNat N ∧ ZFSet.pair j (zfNat 1) ∈ c)) ZFSet.omega ZFSet.omega
  have hd : d ∈ M.carrier := by
    unfold d
    clear_value z
    generalize zfNat.{u} 1 = o at *
    generalize zfNat.{u} N = N' at *
    exact pairSep_mem (by zfdef) hw hw
  refine ⟨d, hd, fun j ↦ ?_⟩
  refine not_not.symm.trans (not_congr ?_)
  rw [ZFSet.mem_pairSep]
  have hzj : zfNat j ∈ z ↔ j < N ∧ y j ≠ x j := by
    rw [ZFSet.mem_sep, zfNat_mem_iff]
    refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨j, rfl, h⟩⟩
    rintro ⟨i, he, h⟩
    exact zfNat_injective he ▸ h
  have hj : (zfNat j ∈ z ∨ ¬ zfNat j ∈ zfNat N ∧ ZFSet.pair (zfNat j) (zfNat 1) ∈ c) ↔
      y j ≠ x j := by
    rw [hzj, zfNat_mem_iff]
    by_cases hjN : j < N
    · simp only [hjN, true_and, not_true, false_and, or_false]
    · rw [hyN j (not_lt.mp hjN), Ne, add_eq_iff]
      simp only [hjN, false_and, not_false_eq_true, true_and, false_or, not_not]
  refine hj.symm.trans ?_
  constructor
  · exact fun h ↦ ⟨_, zfNat_mem_omega j, _, zfNat_mem_omega 1, rfl, rfl, h⟩
  · rintro ⟨j', -, b', -, he, -, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h

/-- The numbers which are read from a sequence form a function. -/
private theorem isFunc_of_blocks {f : ZFSet.{u}} {y : ℕ → Bool}
    (hfs : f ⊆ ZFSet.prod ZFSet.omega ZFSet.omega)
    (hf : ∀ n k : ℕ, ZFSet.pair (zfNat n) (zfNat k) ∈ f ↔ BlockShows (fun j b ↦ y j = b) n k)
    (hy : ∀ n, ∃ k, BlockShows (fun j b ↦ y j = b) n k) :
    ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
  refine ⟨hfs, fun n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨k, hk⟩ := hy n
  refine ⟨_, (hf n k).mpr hk, fun k' hk' ↦ ?_⟩
  obtain ⟨k', rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfs hk')).2
  exact congrArg _ (((hf n k').mp hk').unique (fun j h ↦ by simp [h]) hk)

/-- **The filter at a coordinate can be moved to read a given ordinal.** -/
theorem canRead_sacks (hG : IsGeneric (sacksIterPoset M) G) {C E A : ZFSet.{u}}
    (hB : IsBlockTable M.carrier C E A) {Λ I : ZFSet.{u}} (hT : IsTable M.carrier Λ I)
    (hloc : Localizes M.carrier M.carrier (M.extend _ hG).carrier) :
    CanRead (sacksIterSpec M) rndBinSeqs (showsBlocks C E A) Λ I G := by
  intro γ hγ ζ hζ
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2w := zfNat_mem_omega.{u} 2
  have h2 := trans hw h2w
  have h1 := trans hw (zfNat_mem_omega 1)
  have hF := finSeqs_mem_of_mem hw
  have hγM := trans aleph2In_mem hγ
  obtain ⟨V, hMV, hgen⟩ := exists_generic_coord hG hγ
  obtain ⟨x, hx⟩ := exists_decides hgen
  obtain ⟨X, hX, hXb⟩ := exists_bits_mem hG hγ hgen hx
  let W := M.extend _ hG
  have hMW : M.carrier ⊆ W.carrier := subset_genericExtension _ hG.one_mem
  have hwW := hMW hw
  have h2W := hMW h2
  have h1W := hMW h1
  have h0W := empty_mem W.carrier
  have hCW := hMW hB.cube_mem
  have hEW := hMW hB.start_mem
  have hAW := hMW hB.add_mem
  have hΛW := hMW hT.list_mem
  -- The dense sets.
  have hζM := trans aleph1In_mem hζ
  have hJ : insert ζ ζ ∈ M.carrier := insert_mem hζM hζM
  have hζ1 : insert ζ ζ ∈ aleph1In M.carrier := isLimitOrdinal_aleph1In.2.2 ζ hζ
  have hJ1 := isOrdinal_aleph1In.isTransitive _ hζ1
  have hPW := powersetIn_mem (M := W.carrier) (prod_mem hwW h2W)
  let D := ZFSet.pairSep (fun a s ↦ ∃ n ∈ ZFSet.omega, n ≠ ∅ ∧ ∃ k ∈ ZFSet.omega,
    ZFSet.pair a (ZFSet.pair n k) ∈ Λ ∧ ∃ y ∈ powersetIn W.carrier (ZFSet.prod ZFSet.omega
      (zfNat 2)), Sums y X s ∧ ShowsAt ZFSet.omega C E A (zfNat 1) y n k)
    (insert ζ ζ) (finSeqs ZFSet.omega)
  have hD : D ∈ W.carrier := by
    have h3 := hMW hF
    have h4 := hMW hJ
    unfold D Sums ShowsAt
    generalize zfNat.{u} 1 = o at *
    generalize zfNat.{u} 2 = o₂ at *
    exact pairSep_mem (by zfdef) h4 h3
  have hJc : IsCountableIn W.carrier (insert ζ ζ) := by
    obtain ⟨j, hj, hji⟩ := isCountableIn_of_mem_aleph1In hζ1
    exact ⟨j, hMW hj, hji⟩
  obtain ⟨c, hc, hcf, hcD⟩ := exists_ground_function (S := sacksIterSpec M)
    (sacksIterSpec_allProper M) isLimitOrdinal_aleph2In.2.2 supplies_sacks_rowPreserving.stage hG
    (hMW hJ) hJc hD fun a ha s hs ↦ by
      obtain ⟨L, hL⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs)
      obtain ⟨k, hk, hak⟩ := hT.val a (hJ1 ha) _ (zfNat_mem_omega (L + 1))
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨y, N, hy⟩ := exists_bits (L + 1) k
      let v (j : ℕ) : ZFSet.{u} := if y j = x j then ∅ else zfNat 1
      have hv (j : ℕ) : v j ∈ ZFSet.omega := by
        unfold v
        split_ifs
        exacts [ZFSet.omega_zero, zfNat_mem_omega 1]
      obtain ⟨t, ht, hst, htv⟩ := exists_filling hs hv N
      have htW := hMW (trans hF ht)
      let R (j b : ZFSet.{u}) : Prop := ∃ v ∈ ZFSet.omega, ZFSet.pair j v ∈ t ∧ ∃ b' ∈ zfNat 2,
        ZFSet.pair j b' ∈ X ∧ (v = zfNat 1 ∧ ¬ b = b' ∨ ¬ v = zfNat 1 ∧ b = b')
      have hYW : ZFSet.pairSep R ZFSet.omega (zfNat 2) ∈ W.carrier := by
        unfold R
        generalize zfNat.{u} 1 = o at *
        generalize zfNat.{u} 2 = o₂ at *
        exact pairSep_mem (by zfdef) hwW h2W
      have hn0 : zfNat.{u} (L + 1) ≠ ∅ := fun h ↦
        ZFSet.notMem_empty (zfNat L) (h ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self L))
      refine ⟨t, ht, ZFSet.mem_pairSep.mpr ⟨a, ha, t, ht, rfl, _, zfNat_mem_omega _, hn0, _,
        zfNat_mem_omega k, hak, _, (mem_powersetIn (prod_mem hwW h2W)).mpr ⟨hYW, fun z hz ↦ ?_⟩,
        fun j _ b _ hjb ↦ ?_, (showsAt_iff hB _ _).mpr (hy _ fun j hLj hjN ↦ ?_)⟩, hst⟩
      · obtain ⟨j, hj, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩
      · obtain ⟨j', -, b', -, he, h⟩ := ZFSet.mem_pairSep.mp hjb
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact h
      · refine ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega j, _, bitSet_mem _, rfl, v j, hv j,
          htv j hjN fun h ↦ ?_, _, bitSet_mem _, (hXb j _).mpr rfl, ?_⟩
        · have := zfNat_mem_iff.mp (hL ▸ h)
          omega
        · by_cases hyx : y j = x j
          · refine .inr ⟨?_, congrArg _ hyx⟩
            rw [show v j = ∅ from ite_eq_left hyx]
            exact empty_ne_zfNat_one
          · exact .inl ⟨ite_eq_right hyx, fun h ↦ hyx (bitSet_inj.mp h)⟩
  have hcu := isFunction_of_isFunc hcf
  -- The sum of the generic sequence and `c`, and the function read from it.
  have hinf (N : ℕ) : ∃ j ≥ N, add x c j = true := by
    obtain ⟨j, hj, h⟩ := hx.new hgen (hMV hc) N
    refine ⟨j, hj, ?_⟩
    by_cases hjc : ZFSet.pair (zfNat j) (zfNat 1) ∈ c
    · have h3 := mt (add_eq_iff (x := x)).mp (not_not_intro hjc)
      have h4 := mt h.mp (not_not_intro hjc)
      cases ha : add x c j <;> simp_all
    · exact (add_eq_iff.mpr hjc).trans (h.mpr hjc)
  let Y := ZFSet.pairSep (fun j b ↦ ∃ b' ∈ zfNat 2, ZFSet.pair j b' ∈ X ∧
    (ZFSet.pair j (zfNat 1) ∈ c ∧ ¬ b = b' ∨ ¬ ZFSet.pair j (zfNat 1) ∈ c ∧ b = b'))
    ZFSet.omega (zfNat 2)
  have hcW := hMW hc
  have hY : Y ∈ W.carrier := by
    unfold Y
    generalize zfNat.{u} 1 = o at *
    generalize zfNat.{u} 2 = o₂ at *
    exact pairSep_mem (by zfdef) hwW h2W
  have hYb (j : ℕ) (b : Bool) : Bits Y j b ↔ add x c j = b := by
    rw [Bits, ZFSet.mem_pairSep]
    have h3 := add_eq_iff (x := x) (c := c) (j := j)
    constructor
    · rintro ⟨j', -, b', -, he, b'', hb'', h, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨b'', rfl⟩ := exists_bitSet hb''
      obtain rfl := (hXb _ _).mp h
      rw [bitSet_inj] at h'
      rcases h' with ⟨h', h4⟩ | ⟨h', rfl⟩
      · have h5 := mt h3.mp (not_not_intro h')
        cases hb : b <;> cases hx : x j <;> cases ha : add x c j <;> simp_all
      · exact h3.mpr h'
    · intro h
      refine ⟨_, zfNat_mem_omega j, _, bitSet_mem b, rfl, _, bitSet_mem (x j),
        (hXb j _).mpr rfl, ?_⟩
      rw [bitSet_inj]
      by_cases hjc : ZFSet.pair (zfNat j) (zfNat 1) ∈ c
      · exact .inl ⟨hjc, fun h' ↦ h3.mp (h.trans h') hjc⟩
      · exact .inr ⟨hjc, h.symm.trans (h3.mpr hjc)⟩
  have hYr : Bits Y = fun j b ↦ add x c j = b := funext₂ fun j b ↦ propext (hYb j b)
  let f := ZFSet.pairSep (ShowsAt ZFSet.omega C E A (zfNat 1) Y) ZFSet.omega ZFSet.omega
  have hf : f ∈ W.carrier := by
    unfold f ShowsAt
    generalize zfNat.{u} 1 = o at *
    exact pairSep_mem (by zfdef) hwW hwW
  have hfi (n k : ℕ) : ZFSet.pair (zfNat n) (zfNat k) ∈ f ↔
      BlockShows (fun j b ↦ add x c j = b) n k := by
    rw [ZFSet.mem_pairSep, ← hYr, ← showsAt_iff hB]
    constructor
    · rintro ⟨n', -, k', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega k, rfl, h⟩
  have hfun (y : ℕ → Bool) : ∀ j, y j = true → ¬ y j = false := fun j h ↦ by simp [h]
  have hsub {R : ZFSet.{u} → ZFSet.{u} → Prop} : ZFSet.pairSep R ZFSet.omega ZFSet.omega ⊆
      ZFSet.prod ZFSet.omega ZFSet.omega := fun z hz ↦ by
    obtain ⟨n, hn, k, hk, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩
  obtain ⟨η, hη, h3, h4⟩ := hT.exists_label hMW hloc hf (isFunc_of_blocks hsub hfi
    (exists_blockShows hinf))
  have hζη : ζ ∈ η := by
    by_contra hno
    have hη' : η ∈ insert ζ ζ := by
      rcases (isOrdinal_aleph1In.mem hη).mem_trichotomous (isOrdinal_aleph1In.mem hζ) with
        hl | hl | hl
      exacts [ZFSet.mem_insert_of_mem _ hl, hl ▸ ZFSet.mem_insert _ _, (hno hl).elim]
    obtain ⟨s, -, hsD, hsc⟩ := hcD η hη'
    obtain ⟨a, -, s', -, he, n, hn, hn0, k, hk, h5, y, -, h6, h7⟩ := ZFSet.mem_pairSep.mp hsD
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact h3 _ hn hn0 _ hk h5 ((hfi n k).mpr (((showsAt_iff hB n k).mp h7).mono
      fun j b hb ↦ h6.bits hXb hsc hcu hb))
  -- We change the value at zero.
  obtain ⟨m, hm, hmζ⟩ := hT.surj η hη ζ hζη
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨y, N, hyN, hy0, hyn⟩ := exists_change hinf m
  obtain ⟨d, hd, hyd⟩ := exists_exchange hc hyN
  have hyall (n : ℕ) : ∃ k, BlockShows (fun j b ↦ y j = b) n k := by
    by_cases hn : n = 0
    · exact ⟨m, hn ▸ hy0⟩
    · obtain ⟨k, hk⟩ := exists_blockShows hinf n
      exact ⟨k, hyn n hn k hk⟩
  let f' := ZFSet.pairSep (fun n' k' ↦ ∃ n k : ℕ, n' = zfNat n ∧ k' = zfNat k ∧
    BlockShows (fun j b ↦ y j = b) n k) ZFSet.omega.{u} ZFSet.omega
  have hfi' (n k : ℕ) : ZFSet.pair (zfNat n) (zfNat k) ∈ f' ↔
      BlockShows (fun j b ↦ y j = b) n k := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨n', -, k', -, he, n₁, k₁, rfl, rfl, h⟩
      obtain ⟨h5, h6⟩ := ZFSet.pair_inj.mp he
      rwa [zfNat_injective h5, zfNat_injective h6]
    · exact fun h ↦ ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega k, rfl, n, k, rfl, rfl, h⟩
  have hsame {n k : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hn0 : n ≠ ∅) (hk : k ∈ ZFSet.omega) :
      ZFSet.pair n k ∈ f ↔ ZFSet.pair n k ∈ f' := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have hn0 : n ≠ 0 := fun h ↦ hn0 (h ▸ rfl)
    rw [hfi, hfi']
    refine ⟨hyn n hn0 k, fun h ↦ ?_⟩
    obtain ⟨k', hk'⟩ := exists_blockShows hinf n
    rwa [h.unique (hfun y) (hyn n hn0 k' hk')]
  have hr := exchange_mem (V := M.carrier) hd
  have hl := exchange_levelwise (c := d)
  refine ⟨_, turns_mem h2 hr, turns_isInvolution hl, fun K hK ↦ ?_, f',
    isFunc_of_blocks hsub hfi' hyall, ⟨η, hη,
      fun n hn hn0 k hk ht h ↦ h3 n hn hn0 k hk ht ((hsame hn hn0 hk).mpr h), fun a ha ↦ ?_,
      zfNat m, hm, (hfi' 0 m).mpr hy0, hmζ⟩, fun n l hnl ↦ ?_⟩
  · rw [sacksIterStageQ_eval M hγ hK]
    exact sacks_symmetric hl (subset_genericExtension _ hK.one_mem hr)
  · obtain ⟨n, hn, hn0, k, hk, ht, h⟩ := h4 a ha
    exact ⟨n, hn, hn0, k, hk, ht, (hsame hn hn0 hk).mp h⟩
  · obtain ⟨hn, hk⟩ := ZFSet.pair_mem_prod.mp (hsub hnl)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hk
    exact hx.reads_image hgen (hB.mono hMV) hyd ((hfi' n l).mp hnl)

/-- **The Sacks model is a predictive extension of its ground model.** -/
theorem predictiveExtension_sacks (hCH : CHIn M.carrier) (hG : IsGeneric (sacksIterPoset M) G) :
    PredictiveExtension M.carrier (M.extend _ hG).carrier := by
  have hloc := AllLaver.localizes (S := sacksIterSpec M) supplies_sacks_hasLaverProperty.stage
    (sacksIterSpec_allProper M) (Unpredictable.zero_mem (sacksIterSpec M)) hG
  have hw : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  obtain ⟨C, E, A, hB⟩ := exists_blockTable M.carrier
  exact predictiveExtension_iteration hG allPic_sacks hCH invariant_sacks subsetsOf_sacks
    rndBinSeqs_mem isCountableIn_rndBinSeqs (showsBlocks_mem hB) (fun A' hA γ hγ n hn ↦ by
      obtain ⟨V, hV, hg⟩ := exists_generic_coord hA hγ
      exact reads_blocks hg (hB.mono hV) hn) hloc
    (fun D hD hd ↦ exists_ground_function (S := sacksIterSpec M) (sacksIterSpec_allProper M)
      isLimitOrdinal_aleph2In.2.2 supplies_sacks_rowPreserving.stage hG hw
      (hasInjectionIn_refl hw) hD hd)
    fun _ _ hT ↦ canRead_sacks hG hB hT hloc

/-- **The Sacks model followed by a Souslin tree.** `𝔡 = non(ℳ) = ℵ₁` and a partition of Cantor
space into `ℵ₁` closed sets, with `𝔠 = ℵ₂`, a Souslin tree, the slalom property, bounded
localisation, the separation and unpredictability principles, the splitting diamond and the fan
guessing principle. The splitting columns condition holds exactly for `2^ℵ₁ = 𝔠`. -/
theorem exists_sacks_tree_fanGuessing (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier ∧ (SplittingColumnsIn N.carrier ↔ power = false) ∧
      SplittingDiamondIn N.carrier ∧ FanGuessingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (sacksIterPoset M) (sacksIterPoset M).one_mem_P
  have hCH := hM.ch
  obtain ⟨-, -, hc, -, hu, hP, hT⟩ := sacksIter_closedPartition_profile M hM.diamond hG
  obtain ⟨N, hN, h⟩ := exists_treeExtension_of_iteration hM allPic_sacks (fun _ _ _ _ ↦ rfl) hG hT
    hc (.of_sacks hu hP) (by simp) (by simp)
  have hL := hN.treeStep.lastStep
  have hcN := hL.continuumEqAleph2In hc
  refine ⟨N, h, hcN, hL.slalomPropertyIn (slalomPropertyIn_sacks hCH hG),
    hL.boundedLocalizationIn (boundedLocalizationIn_sacks hCH hG), hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn, ⟨fun h' ↦ ?_, fun h' ↦ ?_⟩,
    hL.splittingDiamondIn (splittingDiamondIn_sacks hCH hG),
    (predictiveExtension_sacks hCH hG).fanGuessingIn_lastStep hc hL⟩
  · exact Bool.eq_false_of_not_eq_true fun hp' ↦
      h.largePower.mp hp' ((splittingColumnsIn_iff hcN).mp h').1
  · exact hL.splittingColumnsIn hc (smallTestsIn_sacks hCH hG)
      (not_not.mp fun h1 ↦ Bool.false_ne_true (h' ▸ h.largePower.mpr h1))

assert_standard_axioms predictiveExtension_sacks
assert_standard_axioms exists_sacks_tree_fanGuessing

end TopologyByExample.Forcing.Capturing

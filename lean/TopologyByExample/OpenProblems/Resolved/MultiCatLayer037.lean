/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.SigmaCentred
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer036
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch01To17
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Spaces.SparseTwin014
public import TopologyByExample.Theorems.Consolidated.PerfectNormal
public import TopologyByExample.Theorems.Consolidated.PerfectNormalPart02
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.TowerUltrafilterPoints

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer037`

DAG-level domain-clustered bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: PerfectNormal/Independence.lean
section _Consolidated_001

/-!
# Independence of eight perfectly normal space questions

The first-order sentence asserts that there is a perfectly normal countably
compact space which is not compact. The ordinal construction verifies it inside
a diamond model. The internal version of Weiss's theorem refutes it in the
Solovay–Tennenbaum model.

The seven further certificates use this same sentence. The equivalences with
the other catalogue propositions are proved in the ambient set universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing FrontierMined

/-- Two countable transitive models of ZFC disagree about the topological sentence. -/
theorem models4864 :
    (∃ N : CTM.{0}, Satisfies N.carrier sentence4864) ∧
    (∃ N : CTM.{0}, ¬ Satisfies N.carrier sentence4864) := by
  obtain ⟨N, _, _, hn⟩ := model4_refutes_4864
  exact ⟨model_of_4864, N, hn⟩

/-- TBE-OP-4864, existence of a noncompact countably compact perfectly normal space. -/
def independent4864 :
    IndependentOfZFC OtherPropsFrontier10T6AndNotCompactAndCountCompact where
  sentence := sentence4864
  isSentence := closed4864
  faithful := faithful4864
  model := models4864.1
  model_not := models4864.2

/-- Neither the sentence nor its negation is derivable in the library's ZFC calculus. -/
theorem independent_sentence4864 :
    ¬ Provable zfcTheory sentence4864 ∧ ¬ Provable zfcTheory (.not sentence4864) :=
  independent4864.independent

/-- TBE-OP-4862, countably compact and non-Lindelöf. -/
def independent4862 :
    IndependentOfZFC OtherPropsFrontier08T6AndNotLindelofAndCountCompact :=
  independent4864.congr op4862.symm

/-- TBE-OP-4863, sequentially compact and non-Lindelöf. -/
def independent4863 :
    IndependentOfZFC OtherPropsFrontier09T6AndNotLindelofAndSeqCompact :=
  independent4864.congr op4863.symm

/-- TBE-OP-4865, sequentially compact and noncompact. -/
def independent4865 :
    IndependentOfZFC OtherPropsFrontier11T6AndNotCompactAndSeqCompact :=
  independent4864.congr op4865.symm

/-- TBE-OP-4866, countably compact and not σ-compact. -/
def independent4866 :
    IndependentOfZFC OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact :=
  independent4864.congr op4866.symm

/-- TBE-OP-4867, sequentially compact and not σ-compact. -/
def independent4867 :
    IndependentOfZFC OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact :=
  independent4864.congr op4867.symm

/-- TBE-OP-4871, countably compact and not weakly locally compact. -/
def independent4871 :
    IndependentOfZFC OtherPropsFrontier20T6AndCountCompactAndNotWlc :=
  independent4864.congr op4871.symm

/-- TBE-OP-4872, sequentially compact and not weakly locally compact. -/
def independent4872 :
    IndependentOfZFC OtherPropsFrontier21T6AndSeqCompactAndNotWlc :=
  independent4864.congr op4872.symm

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end

end _Consolidated_001

-- Source: PfaOca/PcPoints.lean
section _Consolidated_002

/-!
# `P_𝔠`-points and `𝔠`-chain points of `ℕ*` that no autohomeomorphism relates

If every autohomeomorphism of `ℕ*` is trivial and `𝔱 = 𝔠`, there are two points of `ℕ*`, both
`P_𝔠`-points and both intersections of a strictly decreasing well-ordered chain of length `𝔠` of
open sets, that no autohomeomorphism of `ℕ*` maps to each other. They are the tower-generated
ultrafilters of `TowerUltrafilter.exists_pair_points`: the second is not the image of the first
under any map `ℕ → ℕ`, whereas a trivial autohomeomorphism acts on `ℕ*` by such a map.

Under `PFA` every autohomeomorphism of `ℕ*` is trivial (`PfaOca.AutConjugacy`), and the
conjunction `PFA ∧ 𝔱 = 𝔠 ∧ 𝔠 = ℵ₂` is consistent relative to a supercompact cardinal
(`Forcing.pfaTowerAleph2ConsistentRelativeToSupercompact`). This refutes the statements of
TBE-OP-2557 (transitivity of `Aut(ℕ*)` on `P_𝔠`-points) and TBE-OP-3424 (the same for `𝔠`-chain
points).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PfaOca.PcPoints

open TopologyByExample.OpenProblems TopologyByExample.SetTheory

/-- No trivial autohomeomorphism of `ℕ*` maps `p` to the image of `p` under a map `ℕ → ℕ`
other than itself: a trivial map acts on `ultrafilters` by `extend e`. -/
theorem not_exists_homeo_of_trivial
    (hT : ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder, IsTrivialBetaNatAutohomeo h)
    {p q : BetaNatRemainder} (hpq : ∀ f : ℕ → ℕ, q.val ≠ p.val.map f) :
    ¬ ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, h p = q := by
  rintro ⟨h, rfl⟩
  obtain ⟨A, B, e, hA, -, hge⟩ := hT h
  exact hpq _ (AutConjugacy.val_apply_eq_map e hA hge p)

/-- If every autohomeomorphism of `ℕ*` is trivial and `𝔱 = 𝔠`, then `Aut(ℕ*)` is not transitive
on the `P_𝔠`-points of `ℕ*`. -/
theorem not_op2557_of_trivial
    (hT : ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder, IsTrivialBetaNatAutohomeo h)
    (ht : towerNumber = Cardinal.continuum) :
    ¬ Opit1SetTheoretic.HartVanMillMaNotChPcPointsAutohomeo := by
  intro H
  obtain ⟨p, q, hp, hq, -, -, hpq⟩ := TowerUltrafilter.exists_pair_points ht
  exact not_exists_homeo_of_trivial hT hpq (H p q hp hq)

/-- If every autohomeomorphism of `ℕ*` is trivial and `𝔱 = 𝔠`, then `Aut(ℕ*)` is not transitive
on the points of `ℕ*` that are intersections of strictly decreasing well-ordered chains of length
`𝔠` of open sets. -/
theorem not_op3424_of_trivial
    (hT : ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder, IsTrivialBetaNatAutohomeo h)
    (ht : towerNumber = Cardinal.continuum) :
    ¬ PearlTopologyProceedings2.RudinD10MaNotChChainPointsSameTypeInBetaNatRemainder := by
  intro H
  obtain ⟨p, q, -, -, hcp, hcq, hpq⟩ := TowerUltrafilter.exists_pair_points ht
  exact not_exists_homeo_of_trivial hT hpq (H p q hcp hcq)

/-- Under `PFA` and `𝔱 = 𝔠`, `Aut(ℕ*)` is not transitive on the `P_𝔠`-points of `ℕ*`. -/
theorem not_op2557_of_pfa (h : SetTheory.PFA) (ht : towerNumber = Cardinal.continuum) :
    ¬ Opit1SetTheoretic.HartVanMillMaNotChPcPointsAutohomeo :=
  not_op2557_of_trivial (fun g =>
    OcaTrivial.trivial_of_ocat (ocat_of_oca (oca_of_pfa h)) g) ht

/-- Under `PFA` and `𝔱 = 𝔠`, `Aut(ℕ*)` is not transitive on the `𝔠`-chain points of `ℕ*`. -/
theorem not_op3424_of_pfa (h : SetTheory.PFA) (ht : towerNumber = Cardinal.continuum) :
    ¬ PearlTopologyProceedings2.RudinD10MaNotChChainPointsSameTypeInBetaNatRemainder :=
  not_op3424_of_trivial (fun g =>
    OcaTrivial.trivial_of_ocat (ocat_of_oca (oca_of_pfa h)) g) ht

/-- `PFA ∧ 𝔱 = 𝔠 ∧ 𝔠 = ℵ₂` refutes TBE-OP-2557. -/
theorem not_op2557 :
    (SetTheory.PFA ∧ towerNumber = Cardinal.continuum ∧ Cardinal.continuum = Cardinal.aleph 2) →
      ¬ Opit1SetTheoretic.HartVanMillMaNotChPcPointsAutohomeo :=
  fun h => not_op2557_of_pfa h.1 h.2.1

/-- `PFA ∧ 𝔱 = 𝔠 ∧ 𝔠 = ℵ₂` refutes TBE-OP-3424. -/
theorem not_op3424 :
    (SetTheory.PFA ∧ towerNumber = Cardinal.continuum ∧ Cardinal.continuum = Cardinal.aleph 2) →
      ¬ PearlTopologyProceedings2.RudinD10MaNotChChainPointsSameTypeInBetaNatRemainder :=
  fun h => not_op3424_of_pfa h.1 h.2.1

end TopologyByExample.OpenProblems.Solutions.PfaOca.PcPoints

end

end _Consolidated_002

-- Source: TbeOp1757/CantorCore.lean
section _Consolidated_003

/-!
# Box-null subsets of the Cantor space are null-additive

The sufficiency half of the covering characterization of null-additive subsets of the Cantor
group `({0, 1}^ℕ, xor)`, in the box-counting form `CantorBoxNull`: for every sequence of levels
`ℓ k` and every sequence of bounds `B k → ∞`, the set is a countable union of pieces each of
which, for all large `k`, has at most `B k` restrictions to the first `ℓ k` coordinates. We prove

* `isCantorNull_xor_core`: the Borel–Cantelli core;
* `isCantorNull_xor_of_cantorBoxNull`: if `CantorBoxNull Y`, then `Y ⊕ N` is null for every
  null `N` (with `⊕` the coordinatewise xor, written out as in the catalogue statement of
  TBE-OP-1757).

This is the Cantor-space form of the easy direction of Shelah's characterization of
null-additive sets (S. Shelah, *Every null-additive set is meager-additive*), and corresponds to
(i) ⇒ (ii) of Theorem 5.1 in O. Zindulka, *Null-additive sets and packing measures* (preprint,
arXiv:2610.05283), which argues there through Hausdorff measure of products. The proof here is
our own direct argument, the Cantor-space twin of `TbeOp1003.isNull2_add_core`: from a null set
take one sequence of cylinders with summable measures covering each of its points infinitely
often, cut the indices into finite blocks of measure at most `2⁻ⁿ / (h n + 1)`, and take `ℓ n`
beyond every coordinate fixed by the cylinders of block `n`. A translate of such a cylinder by a
point agreeing with a centre `y` on the first `ℓ n` coordinates is the translate by `y`, so no
enlargement is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset
open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp1003 (exists_block)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1757

/-- The xor-sum `Z ⊕ N` of two subsets of the Cantor space, written as in the catalogue
statement of TBE-OP-1757. -/
def xorSet (Z N : Set (ℕ → Bool)) : Set (ℕ → Bool) :=
  {z | ∃ x ∈ Z, ∃ y ∈ N, ∀ n, z n = Bool.xor (x n) (y n)}

/-- `CantorBoxNull Y`: for all levels `ℓ k` and all bounds `B k → ∞`, `Y` is covered by
countably many pieces `S j`, each of which, for all large `k`, is covered by at most `B k`
sequences in the sense of agreement on the first `ℓ k` coordinates. -/
def CantorBoxNull (Y : Set (ℕ → Bool)) : Prop :=
  ∀ ℓ : ℕ → ℕ, ∀ B : ℕ → ℕ, Tendsto B atTop atTop →
    ∃ S : ℕ → Set (ℕ → Bool), Y ⊆ ⋃ j, S j ∧
      ∀ j, ∀ᶠ k in atTop, ∃ F : Finset (ℕ → Bool), F.card ≤ B k ∧
        ∀ x ∈ S j, ∃ y ∈ F, ∀ m < ℓ k, x m = y m

/-- Indexing `i < H`, `k < L` by `i * L + k < H * L`. -/
theorem mul_add_lt_mul {H L i k : ℕ} (hi : i < H) (hk : k < L) : i * L + k < H * L := by
  calc i * L + k < i * L + L := by omega
    _ = (i + 1) * L := by ring
    _ ≤ H * L := Nat.mul_le_mul_right _ hi

/-- A sum over `range (H * L)` of a function of `idx % L` is `H` times the sum over `range L`. -/
theorem sum_range_mul_mod (f : ℕ → ℝ) (H L : ℕ) :
    ∑ idx ∈ range (H * L), f (idx % L) = H * ∑ k ∈ range L, f k := by
  induction H with
  | zero => simp
  | succ H ih =>
    rw [Nat.succ_mul, Finset.sum_range_add, ih]
    have : ∑ x ∈ range L, f ((H * L + x) % L) = ∑ k ∈ range L, f k :=
      Finset.sum_congr rfl fun x hx => by
        rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt (Finset.mem_range.1 hx)]
    rw [this]; push_cast; ring

/-- **The Borel–Cantelli core.** For a null set `N` and a bound `h` there are levels `ℓ n` such
that `Z ⊕ N` is null whenever every point of `Z` agrees, for all large `n`, on the first `ℓ n`
coordinates with one of the points `y n i`, `i < h n`. -/
theorem isCantorNull_xor_core (h : ℕ → ℕ) {N : Set (ℕ → Bool)} (hN : IsCantorNull N) :
    ∃ ℓ : ℕ → ℕ, ∀ (Z : Set (ℕ → Bool)) (y : ℕ → ℕ → ℕ → Bool),
      (∀ z ∈ Z, ∀ᶠ n in atTop, ∃ i < h n, ∀ m < ℓ n, z m = y n i m) →
      IsCantorNull (xorSet Z N) := by
  classical
  obtain ⟨s, v, hsumm, hfreq⟩ := IsCantorNull.exists_frequently hN
  set α : ℕ → ℝ := fun j => (1 / 2 : ℝ) ^ (s j).card with hα_def
  have hα0 : ∀ j, 0 ≤ α j := fun j => by positivity
  -- block boundaries
  set cn : ℕ → ℝ := fun n => (1 / 2 : ℝ) ^ n / ((h n : ℝ) + 1) with hcn_def
  have hcn : ∀ n, 0 < cn n := fun n => by positivity
  have htail : ∀ n, ∃ g : ℕ, ∀ m ≥ g, ∑' k, α (k + m) ≤ cn n := fun n =>
    eventually_atTop.1 ((tendsto_sum_nat_add α).eventually (ge_mem_nhds (hcn n)))
  choose g hg using htail
  set jb : ℕ → ℕ := fun n => n + ∑ i ∈ range (n + 1), g i with hjb_def
  have hjb : StrictMono jb := strictMono_nat_of_lt_succ fun n => by
    simp only [jb, Finset.sum_range_succ _ (n + 1)]; omega
  have hjbg : ∀ n, g n ≤ jb n := fun n => by
    have := Finset.single_le_sum (f := g) (fun i _ => Nat.zero_le _)
      (Finset.self_mem_range_succ n)
    simp only [jb]; omega
  set L : ℕ → ℕ := fun n => jb (n + 1) - jb n with hL_def
  have hblock : ∀ n, ∑ k ∈ range (L n), α (jb n + k) ≤ cn n := by
    intro n
    calc ∑ k ∈ range (L n), α (jb n + k) = ∑ k ∈ range (L n), α (k + jb n) := by
          simp_rw [add_comm (jb n)]
      _ ≤ ∑' k, α (k + jb n) :=
          ((summable_nat_add_iff (jb n)).2 hsumm).sum_le_tsum _ fun k _ => hα0 _
      _ ≤ cn n := hg n (jb n) (hjbg n)
  -- the levels
  set ℓ : ℕ → ℕ := fun n => ((range (L n)).sup fun k => (s (jb n + k)).sup id) + 1 with hℓ_def
  have hℓ : ∀ n, ∀ k < L n, ∀ m ∈ s (jb n + k), m < ℓ n := by
    intro n k hk m hm
    have h1 : m ≤ (s (jb n + k)).sup id := Finset.le_sup (f := id) hm
    have h2 : (s (jb n + k)).sup id ≤ (range (L n)).sup fun k => (s (jb n + k)).sup id :=
      Finset.le_sup (f := fun k => (s (jb n + k)).sup id) (Finset.mem_range.2 hk)
    simp only [ℓ]; omega
  refine ⟨ℓ, fun Z y hy => ?_⟩
  -- the translated cylinders, indexed by `idx = i * L n + k`
  let W : ℕ → Set (ℕ → Bool) := fun n => {z | ∃ i < h n, ∃ k < L n,
    z ∈ cyl (s (jb n + k)) (fun m => Bool.xor (y n i m) (v (jb n + k) m))}
  refine isCantorNull_of_frequently (W := W) (fun n => h n * L n)
    (fun n idx => s (jb n + idx % L n))
    (fun n idx m => Bool.xor (y n (idx / L n) m) (v (jb n + idx % L n) m)) ?_ ?_ ?_
  · rintro n z ⟨i, hi, k, hk, hz⟩
    refine mem_iUnion₂.2 ⟨i * L n + k, Finset.mem_range.2 (mul_add_lt_mul hi hk), ?_⟩
    have hL : 0 < L n := by omega
    have e1 : (i * L n + k) / L n = i := by
      rw [Nat.add_comm, Nat.add_mul_div_right _ _ hL, Nat.div_eq_of_lt hk, zero_add]
    have e2 : (i * L n + k) % L n = k := by
      rw [Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hk]
    simpa only [e1, e2] using hz
  · intro n
    calc ∑ idx ∈ range (h n * L n), (1 / 2 : ℝ) ^ (s (jb n + idx % L n)).card
        = h n * ∑ k ∈ range (L n), α (jb n + k) :=
          sum_range_mul_mod (fun k => α (jb n + k)) (h n) (L n)
      _ ≤ h n * cn n := by gcongr; exact hblock n
      _ = (1 / 2 : ℝ) ^ n * ((h n : ℝ) / ((h n : ℝ) + 1)) := by
          simp only [cn]; field_simp
      _ ≤ (1 / 2 : ℝ) ^ n :=
          mul_le_of_le_one_right (by positivity) (div_le_one_of_le₀ (by linarith)
            (by positivity))
  · rintro _ ⟨q, hq, t, ht, hzq⟩ n₀
    obtain ⟨N₁, hN₁⟩ := eventually_atTop.1 (hy q hq)
    obtain ⟨j, hj, htj⟩ := hfreq t ht (jb (max n₀ N₁))
    obtain ⟨n, hn, hjn₁, hjn₂⟩ := exists_block hjb hj
    obtain ⟨i, hi, hqy⟩ := hN₁ n ((le_max_right _ _).trans hn)
    have hjk : jb n + (j - jb n) = j := Nat.add_sub_cancel' hjn₁
    have hkL : j - jb n < L n := by simp only [L]; omega
    refine ⟨n, (le_max_left _ _).trans hn, i, hi, j - jb n, hkL, fun m hm => ?_⟩
    rw [hjk] at hm ⊢
    have hm' : m < ℓ n := hℓ n (j - jb n) hkL m (by rwa [hjk])
    rw [hzq m, hqy m hm', htj m hm]

/-- **Box-null subsets of the Cantor space are null-additive.** If `CantorBoxNull Y`, then
`Y ⊕ N` is null for every null set `N`. -/
theorem isCantorNull_xor_of_cantorBoxNull {Y N : Set (ℕ → Bool)} (hY : CantorBoxNull Y)
    (hN : IsCantorNull N) : IsCantorNull (xorSet Y N) := by
  classical
  obtain ⟨ℓ, hcore⟩ := isCantorNull_xor_core (fun k => k + 1) hN
  obtain ⟨S, hYS, hS⟩ := hY ℓ (fun k => k + 1) (tendsto_add_atTop_nat 1)
  have hpiece : ∀ j, IsCantorNull (xorSet (S j) N) := by
    intro j
    obtain ⟨K, hK⟩ := eventually_atTop.1 (hS j)
    have hex : ∀ k, ∃ F : Finset (ℕ → Bool), K ≤ k → F.card ≤ k + 1 ∧
        ∀ x ∈ S j, ∃ y ∈ F, ∀ m < ℓ k, x m = y m := by
      intro k
      by_cases hk : K ≤ k
      · obtain ⟨F, hF⟩ := hK k hk
        exact ⟨F, fun _ => hF⟩
      · exact ⟨∅, fun h' => absurd h' hk⟩
    choose G hG using hex
    refine hcore (S j) (fun k i => (G k).toList.getD i fun _ => false) fun z hz => ?_
    filter_upwards [eventually_ge_atTop K] with k hk
    obtain ⟨w, hw, hzw⟩ := (hG k hk).2 z hz
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.1 (Finset.mem_toList.2 hw)
    refine ⟨i, lt_of_lt_of_le (by simpa using hi) (hG k hk).1, fun m hm => ?_⟩
    rw [List.getD_eq_getElem _ _ hi]
    exact hzw m hm
  refine IsCantorNull.mono (isCantorNull_iUnion hpiece) ?_
  rintro _ ⟨q, hq, t, ht, hz⟩
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hYS hq)
  exact mem_iUnion.2 ⟨j, q, hj, t, ht, hz⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1757

end

end _Consolidated_003

-- Source: TbeOp3468.lean
section _Consolidated_004

/-!
# TBE-OP-3468: the square of a compactified `Ψ`-space of size `ℵ₁`

We prove `proved : OkunevOnePointCompactificationPsiSquareDegreeThree`, and the stronger
`psi_square_degree_three`: for every family `A ⊆ 𝒫(ℕ)` of size `ℵ₁`, the square of the
one-point compactification of `Ψ(A)` is `LΣ(≤ 3)` and not `LΣ(≤ 2)`.

The family points form a closed discrete subspace before compactification, so that
their cofinite filter tends to the new point. The remaining points are countable.
The graph cover and the two-point obstruction therefore both apply.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal
open TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3468

private def patch {A : Set (Set ℕ)} : (ℕ ⊕ A) → Set (ℕ ⊕ A)
  | .inl n => {Sum.inl n}
  | .inr a => {Sum.inr a} ∪ {p | ∃ n ∈ a.val, n ∉ (∅ : Finset ℕ) ∧ p = Sum.inl n}

private theorem patch_open {A : Set (Set ℕ)} (q : ℕ ⊕ A) :
    @IsOpen _ (psiTopology A) (patch q) := by
  apply isOpen_generateFrom_of_mem
  cases q with
  | inl n => exact Or.inl ⟨n, rfl⟩
  | inr a => exact Or.inr ⟨a, ∅, rfl⟩

private theorem mem_patch {A : Set (Set ℕ)} (q : ℕ ⊕ A) : q ∈ patch q := by
  cases q <;> simp [patch]

private theorem inr_patch {A : Set (Set ℕ)} {a : A} {q : ℕ ⊕ A} :
    Sum.inr a ∈ patch q ↔ q = Sum.inr a := by
  cases q <;> simp [patch, eq_comm]

private theorem compact_trace {A : Set (Set ℕ)} {C : Set (ℕ ⊕ A)}
    (hc : @IsCompact _ (psiTopology A) C) : (Sum.inr ⁻¹' C : Set A).Finite := by
  let _ := psiTopology A
  obtain ⟨F, hF⟩ := hc.elim_finite_subcover patch patch_open
    (fun x _ => mem_iUnion.2 ⟨x, mem_patch x⟩)
  apply (F.finite_toSet.preimage (f := Sum.inr) Sum.inr_injective.injOn).subset
  intro a ha
  obtain ⟨q, hq, he⟩ := mem_iUnion₂.1 (hF ha)
  change Sum.inr a ∈ F
  exact inr_patch.1 he ▸ hq

private theorem inr_closed {A : Set (Set ℕ)} (a : A) :
    @IsClosed _ (psiTopology A) ({Sum.inr a} : Set (ℕ ⊕ A)) := by
  let _ := psiTopology A
  apply isOpen_compl_iff.1
  apply isOpen_iff_forall_mem_open.2
  intro q hq
  refine ⟨patch q, ?_, patch_open q, mem_patch q⟩
  rintro p hp rfl
  exact hq (inr_patch.1 hp)

/-- For every family of size ℵ₁, the square of its compactified Psi topology has
Lindelöf Σ degree exactly three. In particular this holds for every almost disjoint family. -/
theorem psi_square_degree_three (A : Set (Set ℕ)) (hA : #A = ℵ₁) :
    let t := onePointCompactificationTopology (psiTopology A)
    @IsLSigmaLeFin (Option (ℕ ⊕ A) × Option (ℕ ⊕ A)) (@instTopologicalSpaceProd _ _ t t) 3 ∧
    ¬ @IsLSigmaLeFin (Option (ℕ ⊕ A) × Option (ℕ ⊕ A)) (@instTopologicalSpaceProd _ _ t t) 2 := by
  classical
  let _ := psiTopology A
  let _ := onePointCompactificationTopology (psiTopology A)
  let b (a : A) := some (Sum.inr a : ℕ ⊕ A)
  let d (n : ℕ) := some (Sum.inl n : ℕ ⊕ A)
  have ht : Tendsto b cofinite (𝓝 none) := by
    apply tendsto_nhds_generateFrom_iff.2
    rintro U (⟨V, _, rfl⟩ | ⟨K, hc, _, rfl⟩) hx
    · simp at hx
    · apply mem_cofinite.2
      apply (compact_trace hc).subset
      intro a ha
      by_contra hn
      exact ha (Or.inr ⟨_, hn, rfl⟩)
  have : Uncountable A := aleph0_lt_mk_iff.1 (hA ▸ aleph0_lt_aleph_one)
  refine ⟨square_cover_of_cofinite hA b none ht d ?_, not_square_degree_two b none (by simp [b])
    ?_ ?_⟩
  · rintro (_ | (n | a))
    · exact Or.inl rfl
    · exact Or.inr (Or.inr ⟨n, rfl⟩)
    · exact Or.inr (Or.inl ⟨a, rfl⟩)
  · rintro (_ | q) hq
    · exact (hq rfl).elim
    refine ⟨some '' patch q, isOpen_generateFrom_of_mem (Or.inl ⟨_, patch_open q, rfl⟩),
      ⟨q, mem_patch q, rfl⟩, ?_⟩
    have htq : b ⁻¹' (some '' patch q) ⊆ Sum.inr ⁻¹' ({q} : Set (ℕ ⊕ A)) := by
      rintro a ⟨v, hv, he⟩
      have : v = Sum.inr a := Option.some.inj he
      exact (inr_patch.1 (this ▸ hv)).symm
    exact ((finite_singleton q).preimage Sum.inr_injective.injOn).subset htq
  · intro a
    let U : Set (Option (ℕ ⊕ A)) := {none} ∪ some '' ({Sum.inr a} : Set (ℕ ⊕ A))ᶜ
    exact ⟨U, isOpen_generateFrom_of_mem (Or.inr ⟨_, isCompact_singleton, inr_closed a, rfl⟩),
      Or.inl rfl, by simp [U, b]⟩

/-- An almost disjoint family of size ℵ₁ witnesses the degree-three assertion. -/
theorem proved : OkunevOnePointCompactificationPsiSquareDegreeThree := by
  obtain ⟨A, hA, hc⟩ := TbeOp4756.exists_almostDisjointFamily_mk_eq_aleph_one
  exact ⟨A, ⟨hA.infinite_members, fun _ hx _ hy h => hA.finite_inter hx hy h⟩, hc,
    (psi_square_degree_three A hc).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3468

end

end _Consolidated_004

-- Source: TypeBEasyHalves.lean
section _Consolidated_005

/-!
# One side of four catalogue statements from known results

Each theorem below proves one direction of a catalogue statement under a hypothesis certified
consistent with ZFC, by applying a known result:

* TBE-OP-1257, under `CH`: a closed discrete subset of a separable countably paracompact space
  has cardinality less than `𝔠` (Fleissner), so it is countable;
* TBE-OP-3444, under `MA(σ-centred) + ¬CH`: the Gruenhage–Nyikos space `D(Q)` over a symmetric
  set `Q` of size `ℵ₁` is a nonmetrizable compactum with completely normal square;
* TBE-OP-1726, under `CH`: a Tychonoff space of weight less than `𝔠 = ℵ₁` is second countable,
  hence a dense subspace of a metrizable compactum;
* TBE-OP-3412, from a Souslin tree: a compact interval of a Souslin line is a compact, hence
  Lindelöf paracompact `p`-space, which is ccc and first countable but not separable;
* the conclusion of the follow-up TBE-OP-11160 (TBE-OP-1257 with collectionwise normality as
  the conclusion), refuted under `MA(σ-centred) + ¬CH`: in a separable collectionwise normal `T₁`
  space every closed discrete set is countable, so the Niemytzki plane over a `Q`-set of size
  `ℵ₁` is not collectionwise normal. TBE-OP-11160 itself asks whether `2^{ℵ₀} < 2^{ℵ₁}` implies
  the conclusion, which this does not answer (the model has `2^{ℵ₀} = 2^{ℵ₁}`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TypeBEasyHalves

open TopologyByExample.SetTheory TopologyByExample.SuslinLine

/-! ### TBE-OP-1257 under `CH` -/

/-- TBE-OP-1257: under `CH`, every closed discrete subset of a separable countably paracompact
space is countable. -/
theorem op1257 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    EncyclopediaAndHandbook.JonesInequalityCountablyParacompactSeparableNoUncountableClosedDiscrete
    := by
  intro X _ _ _ _ _ D hDc hDd
  have := hDd.to_subtype
  have h := hDc.mk_lt_continuum_of_countablyParacompactSpace
  rw [hCH] at h
  exact Cardinal.le_aleph0_iff_set_countable.1 (Cardinal.lt_aleph_one_iff.1 h)

/-! ### TBE-OP-3444 under `MA(σ-centred) + ¬CH` -/

/-- TBE-OP-3444: under `MA(σ-centred) + ¬CH` there is a nonmetrizable compact Hausdorff space
whose square is completely normal. -/
theorem op3444 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    CompactaAndHomogeneity.GruenhageLuzinImpliesHereditarilyNormalSquareNonmetrizable := by
  open GruenhageNyikos in
  have hQ := gapQ_sub
  have : CompactSpace (PartialDoubleArrow gapQ) := PartialDoubleArrow.compactSpace hQ
  have : SeparableSpace (PartialDoubleArrow gapQ) := PartialDoubleArrow.separableSpace hQ
  refine ⟨PartialDoubleArrow gapQ, inferInstance, inferInstance, inferInstance, fun hm ↦ ?_,
    completelyNormalSpace_sq h.2.1 h.2.2.1 hQ gapQ_symm gapQ_card.le⟩
  have : SecondCountableTopology (PartialDoubleArrow gapQ) := by
    let := metrizableSpaceMetric (PartialDoubleArrow gapQ)
    infer_instance
  exact (not_hereditarilyParacompact_and_not_hereditarilySeparable_sq hQ gapQ_symm
    gapQ_uncountable).2 CompactHausdorff.secondCountable_hereditarilySeparable

/-! ### TBE-OP-1726 under `CH` -/

/-- A space whose weight is countable is second countable. -/
theorem secondCountableTopology_of_topWeight_le {X : Type} [TopologicalSpace X]
    (h : topWeight X ≤ ℵ₀) : SecondCountableTopology X := by
  have hne : {κ : Cardinal | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨_, _, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hB, hBk⟩ := csInf_mem hne
  have hc : B.Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable, hBk]
    exact h
  exact hB.secondCountableTopology hc

/-- TBE-OP-1726: under `CH`, every first-countable Tychonoff space of weight less than `𝔠`
embeds densely in a first-countable countably compact Tychonoff space. -/
theorem op1726 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    SpmAndArxivSurveys.BardylaNyikosZdomskyyDenseEmbedFirstCountableCountablyCompact := by
  intro X _ _ _ hw
  rw [hCH, Cardinal.lt_aleph_one_iff] at hw
  have := secondCountableTopology_of_topWeight_le hw
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  obtain ⟨F, hF⟩ := HilbertCube.exists_isEmbedding X
  let Y := closure (range F)
  have : CompactSpace Y := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  let := metrizableSpaceMetric (ℕ → unitInterval)
  refine ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance,
    fun x ↦ ⟨F x, subset_closure (mem_range_self x)⟩, ?_, ?_⟩
  · exact hF.codRestrict _ _
  · rw [DenseRange, Subtype.dense_iff]
    rw [← range_comp]
    exact subset_rfl

/-! ### TBE-OP-3412 from a Souslin tree -/

/-- A space satisfying the countable chain condition has countable cellularity. -/
theorem topCellularity_le_aleph0 {X : Type} [TopologicalSpace X]
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    topCellularity X ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨𝒰, h𝒰, hd, rfl⟩
  exact Cardinal.le_aleph0_iff_set_countable.2 (h 𝒰 h𝒰 hd)

/-- A compact Hausdorff space is a paracompact `p`-space: the map to a point is perfect. -/
theorem isParacompactPSpace_of_compactSpace {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [Nonempty X] : PearlTopologyProceedings2.IsParacompactPSpace X :=
  ⟨inferInstance, Unit, inferInstance, fun _ ↦ (), inferInstance, continuous_const,
    fun _ _ ↦ (Set.toFinite _).isClosed, fun _ ↦ ⟨Classical.arbitrary X, rfl⟩,
    fun _ ↦ isClosed_univ.isCompact.of_isClosed_subset (by
      convert isClosed_univ (X := X)
      ext; simp) (subset_univ _)⟩

/-- TBE-OP-3412: if there is a Souslin tree, some Lindelöf ccc paracompact `p`-space of countable
tightness is not separable. -/
theorem not_op3412 (h : ExistsBinarySouslinTree) :
    ¬ PearlTopologyProceedings2.ArhangelskiiS32MaNotChLindelofCccPSpaceCountablyTightSeparable := by
  intro hQ
  let X := SuslinProductCone.Interval h
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  have : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  exact SuslinProductCone.interval_not_separable h
    (hQ X inferInstance isParacompactPSpace_of_compactSpace
      (topCellularity_le_aleph0 countableChainCondition_of_hereditarilyLindelofSpace)
      inferInstance)

/-! ### TBE-OP-11160 under `MA(σ-centred) + ¬CH` -/

/-- The singletons of a closed discrete subset of a space form a discrete family. -/
theorem isDiscreteFamily_singleton {X : Type} [TopologicalSpace X] {D : Set X}
    (hDc : IsClosed D) (hDd : IsDiscrete D) :
    IsDiscreteFamily (fun d : D ↦ ({(d : X)} : Set X)) := by
  have := hDd.to_subtype
  intro x
  by_cases hx : x ∈ D
  · obtain ⟨U, hU, hUx⟩ := isOpen_induced_iff.1 (isOpen_discrete {(⟨x, hx⟩ : D)})
    refine ⟨U, hU, ?_, ?_⟩
    · have : (⟨x, hx⟩ : D) ∈ Subtype.val ⁻¹' U := hUx ▸ rfl
      exact this
    · have key : ∀ i : D, (U ∩ {(i : X)}).Nonempty → i = ⟨x, hx⟩ := by
        rintro i ⟨y, hyU, rfl⟩
        have : i ∈ Subtype.val ⁻¹' U := hyU
        rw [hUx] at this
        exact this
      exact fun i j hi hj ↦ (key i hi).trans (key j hj).symm
  · refine ⟨Dᶜ, hDc.isOpen_compl, hx, ?_⟩
    rintro i j ⟨y, hy, rfl⟩
    exact absurd i.property hy

/-- In a separable collectionwise normal `T₁` space every closed discrete set is countable. -/
theorem countable_of_isCollectionwiseNormal {X : Type} [TopologicalSpace X] [T1Space X]
    [SeparableSpace X] (hX : IsCollectionwiseNormal X) {D : Set X} (hDc : IsClosed D)
    (hDd : IsDiscrete D) : D.Countable := by
  obtain ⟨U, hU, hdisj⟩ := hX D (fun d ↦ {(d : X)}) (fun _ ↦ isClosed_singleton)
    (isDiscreteFamily_singleton hDc hDd)
  have := NiemytzkiQSet.countable_of_separated U
    (fun d ↦ ⟨(hU d).1, (hU d).2 (mem_singleton _)⟩) hdisj
  exact Cardinal.le_aleph0_iff_set_countable.1 this

/-- The conclusion of TBE-OP-11160 fails in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂`: some
regular separable countably paracompact space is not collectionwise normal. -/
theorem not_op11160 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ EncyclopediaAndHandbook.TallCountablyParacompactSeparableCollectionwiseNormal := by
  intro hQ
  refine NiemytzkiQSet.not_op1257 h fun X _ hr ht hs hcp D hDc hDd ↦ ?_
  have := hs
  exact countable_of_isCollectionwiseNormal (hQ X hr ht hs hcp) hDc hDd

end TopologyByExample.OpenProblems.Solutions.TypeBEasyHalves

end

end _Consolidated_005

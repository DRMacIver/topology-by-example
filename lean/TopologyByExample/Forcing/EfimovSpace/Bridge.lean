/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Internal
public import TopologyByExample.Forcing.EfimovSpace.Space
public import TopologyByExample.Forcing.EfimovTree.Bridge
import all TopologyByExample.Forcing.EfimovTree.Bridge
import all TopologyByExample.Forcing.SplittingCompacta.Bridge
import all TopologyByExample.Forcing.FanGuessing.Bridge

/-!
# Systems of nodes with refinements in the universe

If the internal form of the existence of a system of nodes with refinements holds in the universe
of all sets, then there is such a system, and so the tree splitting principle holds:

* `RefinedSplittingIn.treeSplitting`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Set Filter Runs
open _root_.TopologyByExample.Forcing.SplittingCompacta
open _root_.TopologyByExample.Forcing.EfimovTree
open _root_.TopologyByExample.SplittingCompacta
open _root_.TopologyByExample.SplittingCompacta.System
open _root_.TopologyByExample.EfimovTree (TreeSplitting IsStat isStat_univ GoodOn drops)
open OrdinalCombinatorics (OmegaOne)

local notation "ov" => SplittingCompacta.val

variable {I R C L : ZFSet.{0}} {S : System} {x : OmegaOne → Branch} {y : Branch}
  {a b c d q u v : OmegaOne}

/-! ### Codes -/

private theorem rowCut_rows {s : ZFSet.{0}} : RowCut (rows x) (ov u) (ov a) s ↔
    s = node (x u) a := by
  constructor
  · rintro ⟨hs, h⟩
    exact eq_node hs fun ξ hξ ↦ (h _ (val_mem_val.mpr hξ)).trans mem_rows
  · rintro rfl
    refine ⟨node_subset _ a, fun ξ hξ ↦ ?_⟩
    obtain ⟨ξ, hlt, rfl⟩ := SplittingCompacta.mem_val.mp hξ
    rw [mem_node, mem_rows]
    exact and_iff_right hlt

/-- The code of a function. -/
private noncomputable def graph (f : OmegaOne → OmegaOne) : ZFSet.{0} := enc pr {p | p.2 = f p.1}

private theorem mem_graph {f : OmegaOne → OmegaOne} : ZFSet.pair (ov u) (ov a) ∈ graph f ↔
    a = f u :=
  pair_mem_enc

private theorem mem_code {A : Set OmegaOne} : ov u ∈ enc ov A ↔ u ∈ A := code_mem_enc val_injective

private theorem code_subset {A : Set OmegaOne} : enc ov A ⊆ aleph1In U := fun _ h ↦
  let ⟨a, _, h⟩ := mem_enc.mp h
  h ▸ val_mem a

private theorem exists_code {A : ZFSet.{0}} (hA : A ⊆ aleph1In U) : enc ov {u | ov u ∈ A} = A := by
  ext z
  refine mem_enc.trans ⟨fun ⟨a, ha, h⟩ ↦ h ▸ ha, fun hz ↦ ?_⟩
  obtain ⟨a, rfl⟩ := (mem_aleph1 z).mp (hA hz)
  exact ⟨a, hz, rfl⟩

private theorem givesPlaces_graph (f : OmegaOne → OmegaOne) : GivesPlaces (aleph1In U)
    (graph f) := by
  intro u hu
  obtain ⟨u, rfl⟩ := (mem_aleph1 u).mp hu
  refine ⟨_, val_mem (f u), mem_graph.mpr rfl, fun b hb h ↦ ?_⟩
  obtain ⟨b, rfl⟩ := (mem_aleph1 b).mp hb
  rw [mem_graph.mp h]

private theorem statAt_iff {A : Set OmegaOne} : StatAt U (aleph1In U) (enc ov A) ↔ IsStat A := by
  constructor
  · intro h f
    have hC : ∃ α ∈ enc ov A, α ∈ enc ov {δ | (Iio δ).Nonempty ∧ ∀ ξ < δ, f ξ < δ} := by
      refine h.2 _ (mem_univ _) ⟨code_subset, fun α hα ↦ ?_, fun α hα hne hcl ↦ ?_⟩
      · obtain ⟨α, rfl⟩ := (mem_aleph1 α).mp hα
        obtain ⟨δ, -, ⟨ξ, hξ⟩, hδ⟩ := isStat_univ fun ξ ↦ max α (f ξ)
        exact ⟨ov δ, mem_code.mpr ⟨⟨ξ, hξ⟩, fun ξ hξ ↦ (le_max_right _ _).trans_lt (hδ ξ hξ)⟩,
          val_mem_val.mpr ((le_max_left _ _).trans_lt (hδ ξ hξ))⟩
      · obtain ⟨α, rfl⟩ := (mem_aleph1 α).mp hα
        have hcl (ξ : OmegaOne) (hξ : ξ < α) : f ξ < α := by
          obtain ⟨γ, hγ, h₁, h₂⟩ := hcl _ (val_mem_val.mpr hξ)
          obtain ⟨γ, hγ', rfl⟩ := mem_enc.mp hγ
          exact (hγ'.2 ξ (val_mem_val.mp h₁)).trans (val_mem_val.mp h₂)
        refine mem_code.mpr ⟨?_, hcl⟩
        by_contra! h
        refine hne ((ZFSet.eq_empty _).mpr fun z hz ↦ ?_)
        obtain ⟨ξ, hξ, -⟩ := SplittingCompacta.mem_val.mp hz
        exact h.subset hξ
    obtain ⟨α, hα, hαC⟩ := hC
    obtain ⟨δ, hδ, rfl⟩ := mem_enc.mp hα
    exact ⟨δ, hδ, mem_code.mp hαC⟩
  · refine fun h ↦ ⟨code_subset, fun C _ ⟨hC, hun, hcl⟩ ↦ ?_⟩
    have hex (ξ : OmegaOne) : ∃ γ, ov γ ∈ C ∧ ξ < γ := by
      obtain ⟨γ, hγ, hlt⟩ := hun _ (val_mem ξ)
      obtain ⟨γ, rfl⟩ := (mem_aleph1 γ).mp (hC hγ)
      exact ⟨γ, hγ, val_mem_val.mp hlt⟩
    choose f hf hlt using hex
    obtain ⟨δ, hδ, ⟨ξ, hξ⟩, hδf⟩ := h f
    refine ⟨ov δ, mem_code.mpr hδ, hcl _ (val_mem δ) (fun h ↦ ?_) fun β hβ ↦ ?_⟩
    · exact ZFSet.notMem_empty (ov ξ) (h ▸ val_mem_val.mpr hξ)
    · obtain ⟨β, hβδ, rfl⟩ := SplittingCompacta.mem_val.mp hβ
      exact ⟨_, hf β, val_mem_val.mpr (hlt β), val_mem_val.mpr (hδf β hβδ)⟩

private theorem dropAt_iff {Δ : Set OmegaOne} {D : OmegaOne → OmegaOne} :
    DropAt (enc ov Δ) (rows x) (graph D) (ov u) (ov v) (ov q) ↔ q < u ∧ q ∈ Δ ∧
      (q < v ∧ IsDiff (x u) (x v) q ∨ q = D v ∧ v ≤ D v ∧ AgreeBelow (x u) (x v) v) := by
  have hle : (∀ ξ ∈ ov v, ξ ∈ ov q) ↔ v ≤ q := by
    refine ⟨fun h ↦ not_lt.mp fun hlt ↦ ?_, fun h ξ hξ ↦ ?_⟩
    · exact (val_mem_val.mp (h _ (val_mem_val.mpr hlt))).false
    · obtain ⟨ξ, hlt, rfl⟩ := SplittingCompacta.mem_val.mp hξ
      exact val_mem_val.mpr (hlt.trans_le h)
  rw [DropAt, val_mem_val, val_mem_val, mem_code, mem_graph, hle, agree_iff, agree_iff, sameAt_iff,
    IsDiff, and_comm (a := ¬ x u q = x v q)]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ or_congr Iff.rfl ?_
  exact and_congr_right fun h ↦ h ▸ Iff.rfl

/-! ### Levels -/

private theorem leaves_iff (hS : Codes I R C S) (h : IsSystem U ZFSet.omega (aleph1In U) I R C)
    (hb : b < a) : Leaves U C (node y a) (ov d) (ov b) ↔
      b = d ∨ d < b ∧ S.real b y (S.level y b d) ≠ y b := by
  refine or_congr val_injective.eq_iff ?_
  rw [val_mem_val]
  refine and_congr_right fun hdb ↦ ?_
  have hc (t : ZFSet.{0}) : Cut (node y a) (ov b) t ↔ t = node y b := by
    constructor
    · rintro ⟨ht, h⟩
      refine eq_node ht fun ξ hξ ↦ (h _ (val_mem_val.mpr hξ)).trans (mem_node.trans ?_)
      exact and_iff_right (hξ.trans hb)
    · rintro rfl
      refine ⟨node_subset y b, fun ξ hξ ↦ ?_⟩
      obtain ⟨ξ, hlt, rfl⟩ := SplittingCompacta.mem_val.mp hξ
      rw [mem_node, mem_node]
      exact and_congr_left fun _ ↦ ⟨fun h ↦ h.trans hb, fun _ ↦ hlt⟩
  have hx : ov b ∈ node y a ↔ y b = true := mem_node.trans (and_iff_right hb)
  have he : (Tr C (ov b) (node y b) (ov d) ↔ ov b ∈ node y a) ↔
      S.real b y (S.level y b d) = y b := by
    rw [hS.side h y hdb, hx]
    exact Bool.eq_iff_iff.symm
  refine ⟨fun ⟨t, _, ht, hn⟩ ↦ ?_, fun hn ↦ ⟨_, mem_univ _, (hc _).mpr rfl, he.not.mpr hn⟩⟩
  obtain rfl := (hc t).mp ht
  exact he.not.mp hn

private theorem level_of_isLevel (hS : Codes I R C S)
    (h : IsSystem U ZFSet.omega (aleph1In U) I R C) {n : ℕ}
    (hn : IsLevel U I C (ov a) (node y a) (ov d) (zfNat n)) : S.level y a d = n := by
  obtain ⟨b', hb', hbn, hl, hmin⟩ := hn
  obtain ⟨b, hb, rfl⟩ := SplittingCompacta.mem_val.mp hb'
  rw [level_def]
  refine IsLeast.csInf_eq ⟨⟨b, hb, (hS.index a b hb n).mp hbn, (leaves_iff hS h hb).mp hl⟩, ?_⟩
  rintro m ⟨c, hc, hcm, hcl⟩
  by_contra hmn
  exact hmin _ (zfNat_mem_iff.mpr (not_le.mp hmn)) _ (val_mem_val.mpr hc)
    ((hS.index a c hc m).mpr hcm) ((leaves_iff hS h hc).mpr hcl)

private theorem isLevel_iff (hS : Codes I R C S) (h : IsSystem U ZFSet.omega (aleph1In U) I R C)
    (hd : d < a) {n : ℕ} :
    IsLevel U I C (ov a) (node y a) (ov d) (zfNat n) ↔ S.level y a d = n := by
  refine ⟨level_of_isLevel hS h, ?_⟩
  rintro rfl
  obtain ⟨m, hm, hl, -⟩ := h.side _ (val_mem a) _ (mem_univ _) (node_subset y a) _
    (val_mem_val.mpr hd)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  rwa [level_of_isLevel hS h hl]

private theorem forall_mem_zfNat {n m : ℕ} : (∀ k ∈ zfNat.{0} n, k ∈ zfNat.{0} m) ↔ n ≤ m := by
  refine ⟨fun h ↦ not_lt.mp fun hlt ↦ ?_, fun h k hk ↦ ?_⟩
  · exact (zfNat_mem_iff.mp (h _ (zfNat_mem_iff.mpr hlt))).false
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hk)
    exact zfNat_mem_iff.mpr ((zfNat_mem_iff.mp hk).trans_le h)

/-- The code of a truth value. -/
private noncomputable def bit (i : Bool) : ZFSet.{0} := if i then {∅} else ∅

private theorem exists_mem_bit {i : Bool} : (∃ z ∈ bit i, z = ∅) ↔ i = true := by
  cases i
  · exact iff_of_false (fun ⟨z, hz, _⟩ ↦ ZFSet.notMem_empty z hz) Bool.false_ne_true
  · exact iff_of_true ⟨∅, ZFSet.mem_singleton.mpr rfl, rfl⟩ rfl

private theorem avoidsAt_iff (hS : Codes I R C S) (h : IsSystem U ZFSet.omega (aleph1In U) I R C)
    (hq : q < a) {n : ℕ} {i : Bool} :
    AvoidsAt U ZFSet.omega I C (rows x) (ov u) (ov a) (zfNat n) (bit i) (ov q) ↔
      (n ≤ S.level (x u) a q → S.real a (x u) (S.level (x u) a q) ≠ i) := by
  have hi : (Tr C (ov a) (node (x u) a) (ov q) ↔ ∃ z ∈ bit i, z = ∅) ↔
      S.real a (x u) (S.level (x u) a q) = i := by
    rw [hS.side h _ hq, exists_mem_bit]
    exact Bool.eq_iff_iff.symm
  constructor
  · intro H hn
    exact hi.not.mp (H _ (mem_univ _) (rowCut_rows.mpr rfl) _ (zfNat_mem_omega _)
      ((isLevel_iff hS h hq).mpr rfl) (forall_mem_zfNat.mpr hn))
  · intro H s _ hs m hm hl hn
    obtain rfl := rowCut_rows.mp hs
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain rfl := (isLevel_iff hS h hq).mp hl
    exact hi.not.mpr (H (forall_mem_zfNat.mp hn))

private theorem goodOn_of_splitsAt (hS : Codes I R C S)
    (h : IsSystem U ZFSet.omega (aleph1In U) I R C) {H : ZFSet.{0}}
    (hH : ∀ q, ZFSet.pair (ov u) (ov q) ∈ H → q < b)
    (hs : SplitsAt U ZFSet.omega (aleph1In U) I C (rows x) H (ov u) (ov b)) :
    GoodOn S {q | ZFSet.pair (ov u) (ov q) ∈ H} (x u) b := by
  intro hinf
  have key := hs _ (mem_univ _) (rowCut_rows.mpr rfl) fun k hk ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨_, ⟨q, hq, rfl⟩, hlt⟩ := hinf.exists_gt k
    exact ⟨_, zfNat_mem_omega _, zfNat_mem_iff.mpr hlt, _, val_mem q, hq,
      (isLevel_iff hS h (hH q hq)).mpr rfl⟩
  have hex (i : Bool) (k : ℕ) : ∃ q, ZFSet.pair (ov u) (ov q) ∈ H ∧ k < S.level (x u) b q ∧
      S.real b (x u) (S.level (x u) b q) = i := by
    obtain ⟨h₁, h₂⟩ := key _ (zfNat_mem_omega k)
    cases i
    · obtain ⟨m, hm, hkm, q, hq, hqH, hl, hC⟩ := h₂
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨q, rfl⟩ := (mem_aleph1 q).mp hq
      obtain rfl := (isLevel_iff hS h (hH q hqH)).mp hl
      exact ⟨q, hqH, zfNat_mem_iff.mp hkm,
        Bool.eq_false_iff.mpr ((hS.side h _ (hH q hqH)).not.mp hC)⟩
    · obtain ⟨m, hm, hkm, q, hq, hqH, hl, hC⟩ := h₁
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨q, rfl⟩ := (mem_aleph1 q).mp hq
      obtain rfl := (isLevel_iff hS h (hH q hqH)).mp hl
      exact ⟨q, hqH, zfNat_mem_iff.mp hkm, (hS.side h _ (hH q hqH)).mp hC⟩
  refine fun i ↦ infinite_of_forall_exists_gt fun k ↦ ?_
  obtain ⟨q, hq, hk, hi⟩ := hex i k
  exact ⟨_, ⟨⟨q, hq, rfl⟩, hi⟩, hk⟩

/-! ### Stages -/

/-- The stage of a node. -/
private noncomputable def stageOf (L s : ZFSet.{0}) : Ordinal.{0} :=
  open Classical in if h : ∃ ρ, ZFSet.pair s ρ ∈ L then h.choose.rank else 0

private theorem stageOf_eq (h : ∀ s ρ σ, ZFSet.pair s ρ ∈ L → ZFSet.pair s σ ∈ L → ρ = σ)
    {s ρ : ZFSet.{0}} (hρ : ZFSet.pair s ρ ∈ L) : stageOf L s = ρ.rank := by
  have hex : ∃ ρ, ZFSet.pair s ρ ∈ L := ⟨ρ, hρ⟩
  rw [stageOf, dite_eq_left hex, h s _ _ hex.choose_spec hρ]

private theorem stage_lt (h : ∀ s ρ σ, ZFSet.pair s ρ ∈ L → ZFSet.pair s σ ∈ L → ρ = σ)
    (he : EarlierAt U L (rows x) (ov u) (ov b) (ov v) (ov c)) :
    stageOf L (node (x u) b) < stageOf L (node (x v) c) := by
  obtain ⟨s, -, t, -, hs, ht, ρ, -, σ, -, h₁, h₂, h₃⟩ := he
  obtain rfl := rowCut_rows.mp hs
  obtain rfl := rowCut_rows.mp ht
  rw [stageOf_eq h h₁, stageOf_eq h h₂]
  exact ZFSet.rank_lt_of_mem h₃

/-! ### The principle -/

private theorem isRefined (hS : Codes I R C S) (h : IsSystem U ZFSet.omega (aleph1In U) I R C)
    (hsep : ∀ (x : Branch) (y : ℕ → Branch), (∀ n, y n ≠ x) → ∃ a, ∃ᶠ n in atTop, y n ∉ nb S x a)
    (hr : IsRefined U ZFSet.omega (aleph1In U) I C L) :
    TopologyByExample.EfimovSpace.IsRefined S fun b y ↦ stageOf L (node y b) := by
  refine ⟨fun Δ γ n i A a x D hΔ hA hlen hbd havoid ↦ ?_, hsep⟩
  have hΔc : enc ov Δ = aleph1In U ∨ enc ov Δ ∈ aleph1In U := by
    rcases hΔ with rfl | ⟨d, rfl⟩
    · exact .inl (ZFSet.ext fun z ↦ by simp [mem_enc, mem_aleph1])
    · refine .inr ?_
      have : enc ov (Iio d) = ov d := ZFSet.ext fun z ↦
        mem_enc.trans SplittingCompacta.mem_val.symm
      exact this ▸ val_mem d
  have hmA {z : ZFSet.{0}} (hz : z ∈ enc ov A) : ∃ u ∈ A, ov u = z := mem_enc.mp hz
  have hF : IsFam U (aleph1In U) (enc ov Δ) (ov (Order.succ γ)) (enc ov A) (graph a) (graph D) := by
    refine ⟨statAt_iff.mpr hA, givesPlaces_graph a, givesPlaces_graph D,
      fun u hu c hc h q hq hqΔ ↦ ?_, ?_⟩
    · obtain ⟨u, huA, rfl⟩ := hmA hu
      obtain ⟨c, rfl⟩ := (mem_aleph1 c).mp hc
      obtain rfl := mem_graph.mp h
      obtain ⟨q, hqu, rfl⟩ := SplittingCompacta.mem_val.mp hq
      exact val_mem_val.mpr (hlen u huA q hqu (mem_code.mp hqΔ))
    · refine hbd.imp (fun h ↦ ?_) fun h u hu c hc hac z hz ↦ ?_
      · subst h
        exact ZFSet.ext fun z ↦ by simp [mem_enc, mem_aleph1]
      · obtain ⟨u, huA, rfl⟩ := hmA hu
        obtain ⟨c, rfl⟩ := (mem_aleph1 c).mp hc
        obtain rfl := mem_graph.mp hac
        obtain ⟨q, hq, rfl⟩ := SplittingCompacta.mem_val.mp hz
        exact val_mem_val.mpr ((hq.trans_le (h u huA)).trans (Order.lt_succ_of_not_isMax
          (not_isMax_iff.mpr (exists_gt' γ))))
  obtain ⟨A₁, -, H, -, hR⟩ := hr.refine (enc ov Δ) (mem_univ _) hΔc _ (val_mem (Order.succ γ)) _
    (zfNat_mem_omega n) (bit i) (mem_univ _) (enc ov A) (mem_univ _) (rows x) (mem_univ _) (graph a)
      (mem_univ _) (graph D) (mem_univ _) hF fun u hu v hv hvu q hq hd c hc hac ↦ by
        obtain ⟨u, huA, rfl⟩ := hmA hu
        obtain ⟨v, hvA, rfl⟩ := hmA hv
        obtain ⟨c, rfl⟩ := (mem_aleph1 c).mp hc
        obtain ⟨q, rfl⟩ := (mem_aleph1 q).mp hq
        obtain rfl := mem_graph.mp hac
        obtain ⟨h₁, h₂, h₃⟩ := dropAt_iff.mp hd
        exact (avoidsAt_iff hS h (hlen u huA q h₁ h₂)).mpr
          (havoid u huA q ⟨⟨h₁, v, hvA, val_mem_val.mp hvu, h₃⟩, h₂⟩)
  have hAc := exists_code hR.stationary.1
  have hsub : {u | ov u ∈ A₁} ⊆ A := fun u hu ↦ mem_code.mp (hR.subset hu)
  have hbel (u) (hu : ov u ∈ A₁) (q) (hq : ZFSet.pair (ov u) (ov q) ∈ H) : q < u ∧ q ∈ Δ :=
    (hR.below _ hu _ (val_mem q) hq).imp val_mem_val.mp mem_code.mp
  refine ⟨{u | ov u ∈ A₁}, hsub, statAt_iff.mp (hAc.symm ▸ hR.stationary),
    fun u ↦ {q | ZFSet.pair (ov u) (ov q) ∈ H}, ?_, hbel, fun u hu q hq ↦ ?_,
      fun u hu b hb hlb ↦ ?_⟩
  · rintro u hu q ⟨⟨h₁, v, hv, hvu, h₃⟩, h₂⟩
    exact hR.drops _ hu _ hv (val_mem_val.mpr hvu) _ (val_mem q) (dropAt_iff.mpr ⟨h₁, h₂, h₃⟩)
  · obtain ⟨h₁, h₂⟩ := hbel u hu q hq
    exact (avoidsAt_iff hS h (hlen u (hsub hu) q h₁ h₂)).mp
      (hR.avoids _ hu _ (val_mem (a u)) (mem_graph.mpr rfl) _ (val_mem q) hq)
  · refine (hR.good _ hu _ (val_mem (a u)) (mem_graph.mpr rfl) _ (val_mem b)
      (hb.eq_or_lt.imp (congrArg _) val_mem_val.mpr) fun q hq hqΔ ↦ ?_).imp ?_
        (goodOn_of_splitsAt hS h fun q hq ↦ hlb q (hbel u hu q hq).1 (hbel u hu q hq).2)
    · obtain ⟨q, hqu, rfl⟩ := SplittingCompacta.mem_val.mp hq
      exact val_mem_val.mpr (hlb q hqu (mem_code.mp hqΔ))
    · rintro ⟨v, hv, hvA, c, hc, hac, he⟩
      obtain ⟨v, hvu, rfl⟩ := SplittingCompacta.mem_val.mp hv
      obtain ⟨c, rfl⟩ := (mem_aleph1 c).mp hc
      obtain rfl := mem_graph.mp hac
      exact ⟨v, hvu, mem_code.mp hvA, stage_lt (fun s ρ σ ↦ hr.stage_unique s (mem_univ _) ρ
        (mem_univ _) σ (mem_univ _)) he⟩

/-- **If the internal form of the existence of a system of nodes with refinements holds in the
universe, then the tree splitting principle holds.** -/
theorem RefinedSplittingIn.treeSplitting (h : RefinedSplittingIn (Set.univ : Set ZFSet.{0})) :
    TreeSplitting := by
  obtain ⟨I, -, R, -, C, -, L, -, h, hr⟩ := h
  obtain ⟨S, hS⟩ := exists_codes h
  refine (isRefined hS h (fun x y hy ↦ ?_) hr).treeSplitting
  classical
  let y' (i : OmegaOne) : Branch := if h : ∃ n, num n = i then y h.choose else x
  have hy' (n : ℕ) : y' (num n) = y n := by
    have hex : ∃ m, num m = num n := ⟨n, rfl⟩
    exact (dite_eq_left hex).trans (congrArg y (num_injective hex.choose_spec))
  obtain ⟨a, ha, hsep⟩ := hr.separate (rows fun _ ↦ x) (mem_univ _) (rows y') (mem_univ _)
    _ (val_mem (num 0)) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨ξ, hξ⟩ := Function.ne_iff.mp (hy n)
      refine ⟨_, val_mem ξ, ?_⟩
      rw [← val_num, sameAt_iff, hy']
      exact hξ.symm
  obtain ⟨a, rfl⟩ := (mem_aleph1 a).mp ha
  refine ⟨a, frequently_atTop.mpr fun m ↦ ?_⟩
  obtain ⟨n, hn, hmn, hk⟩ := hsep _ (zfNat_mem_omega m)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine ⟨n, (zfNat_mem_iff.mp hmn).le, fun hyn ↦ hk ?_⟩
  rw [← val_num, hS.keepsAt h, hy']
  exact hyn

end TopologyByExample.Forcing.EfimovSpace

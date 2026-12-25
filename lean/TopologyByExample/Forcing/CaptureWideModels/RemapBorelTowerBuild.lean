/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelGuideSeed
public import TopologyByExample.Forcing.CaptureWideModels.RemapEmbed

/-!
# Remapping coherence and seeded `ω₁`-families of `BorelChoiceOp`s

Connects `RemapFanBuild`, `RemapEmbed`, `BorelGuideLift`, and
`BorelGuideSeed` for the unified `RemapStageData` tower:

1. `fan_eval_remap_eq`: for any coherent sequence of `FanTableLevel`s across
   arities `n : ℕ` (with `level (n + 1)`), `remapEntryAt P_tag kinds (n + 1) δ`
   preserves exact generic evaluations across all `k : ℕ` and all entries
   `e ∈ entries M.carrier true` (zero edits to `RemapFanBuild.lean`).
2. `borel_eval_remap_eq`: the identical evaluation-preservation theorem for
   any `BorelTable` sequence fixing `baseTag` and out-of-slice tags to the
   top cone `B_n`.
3. `BorelChoiceOp.padRight_disagree_nonpos`: specializes `disagree_nonpos` to
   right-padding `(n → n + k)`, giving `g_r^{(n)} ⊆ g_r^{(n+k)}` in every lift.
4. `BorelGuideLiftSeq` and `exists_borelGuideLiftSeq`: builds an
   `aleph1In V`-indexed family of `BorelChoiceOp`s seeded with
   `BorelGuideSeed.exists_liftRequest_seed` for every positive joint Borel
   test `R ∈ borel V X (zfNat (m + l))` with `R ∩ (U^m × B)` positive.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureBorelStep CaptureTheta
open TagPartition

/-! ### 1. Exact evaluation preservation under `remapEntryAt` -/

/-- Helper: `preimage` of `emb n 0` equals `H` when `emb n 0` is the identity on `(Q n).P`. -/
private theorem preimage_zero_eq {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    (e : CompleteEmbedding Q Q) (hid : ∀ p ∈ Q.P, apply e.fn p = p)
    {H : Set ZFSet.{u}} (hH : IsGeneric Q H) : e.preimage H = H := by
  ext p; constructor
  · rintro ⟨hp, h⟩; rwa [hid p hp] at h
  · intro hp; exact ⟨hH.subset hp, by rwa [hid p (hH.subset hp)]⟩

/-- Helper: `preimage` composes along `hcomm`. -/
private theorem preimage_step_eq {M : CTM.{u}} {Q : ℕ → ForcingPoset M.carrier}
    (emb : ∀ n k, CompleteEmbedding (Q n) (Q (n + k)))
    (hcomm : ∀ n k r, ∀ p ∈ (Q n).P,
      apply (emb n (k + r)).fn p = apply (emb (n + k) r).fn (apply (emb n k).fn p))
    (a b : ℕ) (H : Set ZFSet.{u}) :
    (emb a b).preimage ((emb (a + b) 1).preimage H) = (emb a (b + 1)).preimage H := by
  ext p; constructor
  · rintro ⟨hp, _, h⟩; exact ⟨hp, by rwa [hcomm a b 1 p hp]⟩
  · rintro ⟨hp, h⟩; exact ⟨hp, (emb a b).apply_mem_P hp, by rwa [← hcomm a b 1 p hp]⟩

/-- Exact evaluation preservation across arbitrary `k : ℕ` for any coherent
sequence of `FanTableLevel`s at a `fan` coordinate (`apply kinds δ = zfNat 1`). -/
theorem fan_eval_remap_eq {M : CTM.{u}} (P_tag : TagPartition M) {kinds δ m : ZFSet.{u}}
    (hfan : apply kinds δ = zfNat 1)
    {Q : ℕ → ForcingPoset M.carrier} {U : ℕ → ZFSet.{u}}
    (emb : ∀ n k, CompleteEmbedding (Q n) (Q (n + k)))
    (hemb0 : ∀ n, ∀ p ∈ (Q n).P, apply (emb n 0).fn p = p)
    (hcomm : ∀ n k r, ∀ p ∈ (Q n).P,
      apply (emb n (k + r)).fn p = apply (emb (n + k) r).fn (apply (emb n k).fn p))
    (L : ∀ n, FanTableLevel P_tag (Q n) m (U n) (n + 1))
    (hstep : ∀ n, ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
      P_tag.InSliceUpTo (n + 1) ξ → ∀ G, IsGeneric (Q (n + 1)) G →
        val G (apply (L (n + 1)).X (ZFSet.pair r ξ)) =
          val ((emb n 1).preimage G) (apply (L n).X (ZFSet.pair r ξ)))
    (n k : ℕ) {e : ZFSet.{u}} (he : e ∈ entries M.carrier true)
    (G : Set ZFSet.{u}) (hG : IsGeneric (Q (n + k)) G) :
    val G (apply (L (n + k)).X (remapEntryAt P_tag kinds (n + 1) δ e)) =
      val ((emb n k).preimage G) (apply (L n).X e) := by
  obtain ⟨r, hr, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
  rw [remapEntryAt_fan P_tag kinds (n + 1) hfan, P_tag.remapEntry_pair]
  have hstay : ∀ (t : ℕ) (ζ : ZFSet.{u}), ζ ∈ aleph1In M.carrier →
      P_tag.InSliceUpTo (n + 1) ζ →
      ∀ H, IsGeneric (Q (n + t)) H →
        val H (apply (L (n + t)).X (ZFSet.pair r ζ)) =
          val ((emb n t).preimage H) (apply (L n).X (ZFSet.pair r ζ)) := by
    intro t
    induction t with
    | zero =>
      intro ζ _ _ H hH
      have h := preimage_zero_eq (emb n 0) (hemb0 n) hH
      change val H (apply (L n).X (ZFSet.pair r ζ)) = val ((emb n 0).preimage H) _
      rw [h]
    | succ t ih =>
      intro ζ hζ hζs H hH
      have h1 := hstep (n + t) r hr ζ hζ
        (hζs.mono P_tag (Nat.add_le_add_right (Nat.le_add_right n t) 1)) H hH
      have h2 := ih ζ hζ hζs ((emb (n + t) 1).preimage H) ((emb (n + t) 1).preimage_isGeneric hH)
      have h3 := preimage_step_eq emb hcomm n t H
      exact h1.trans (h2.trans (congrArg (fun F ↦ val F (apply (L n).X (ZFSet.pair r ζ))) h3))
  by_cases hξs : P_tag.InSliceUpTo (n + 1) ξ
  · rw [P_tag.projTag_eq_of_inSlice (n + 1) hξs]
    exact hstay k ξ hξ hξs G hG
  · have hproj : P_tag.projTag (n + 1) ξ = P_tag.baseTag := by
      unfold TagPartition.projTag; simp [hξs]
    rw [hproj, hstay k P_tag.baseTag P_tag.baseTag_mem (P_tag.baseTag_inSlice (n + 1)) G hG]
    rw [(L n).X_base r hr ((emb n k).preimage G) ((emb n k).preimage_isGeneric hG),
      (L n).X_top_out r hr ξ hξ hξs ((emb n k).preimage G) ((emb n k).preimage_isGeneric hG)]

/-- Exact evaluation preservation across arbitrary `k : ℕ` for any coherent
sequence of `BorelTable`s at a `borel` coordinate (`apply kinds δ = zfNat 2`)
whose `baseTag` and out-of-slice tags evaluate to the top cone `val G (B n)`. -/
theorem borel_eval_remap_eq {M : CTM.{u}} (P_tag : TagPartition M) {kinds δ : ZFSet.{u}}
    (hborel : apply kinds δ = zfNat 2)
    {Q : ℕ → ForcingPoset M.carrier} {B T : ℕ → ZFSet.{u}}
    (emb : ∀ n k, CompleteEmbedding (Q n) (Q (n + k)))
    (hemb0 : ∀ n, ∀ p ∈ (Q n).P, apply (emb n 0).fn p = p)
    (hcomm : ∀ n k r, ∀ p ∈ (Q n).P,
      apply (emb n (k + r)).fn p = apply (emb (n + k) r).fn (apply (emb n k).fn p))
    (hT_base : ∀ n, ∀ r ∈ aleph1In M.carrier, ∀ G, IsGeneric (Q n) G →
      val G (apply (T n) (ZFSet.pair r P_tag.baseTag)) = val G (B n))
    (hT_out : ∀ n, ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
      ¬ P_tag.InSliceUpTo n ξ → ∀ G, IsGeneric (Q n) G →
        val G (apply (T n) (ZFSet.pair r ξ)) = val G (B n))
    (hstep : ∀ n, ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
      P_tag.InSliceUpTo n ξ → ∀ G, IsGeneric (Q (n + 1)) G →
        val G (apply (T (n + 1)) (ZFSet.pair r ξ)) =
          val ((emb n 1).preimage G) (apply (T n) (ZFSet.pair r ξ)))
    (n k : ℕ) {e : ZFSet.{u}} (he : e ∈ entries M.carrier true)
    (G : Set ZFSet.{u}) (hG : IsGeneric (Q (n + k)) G) :
    val G (apply (T (n + k)) (remapEntryAt P_tag kinds n δ e)) =
      val ((emb n k).preimage G) (apply (T n) e) := by
  obtain ⟨r, hr, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
  rw [remapEntryAt_borel P_tag kinds n hborel, P_tag.remapEntry_pair]
  have hstay : ∀ (t : ℕ) (ζ : ZFSet.{u}), ζ ∈ aleph1In M.carrier →
      P_tag.InSliceUpTo n ζ →
      ∀ H, IsGeneric (Q (n + t)) H →
        val H (apply (T (n + t)) (ZFSet.pair r ζ)) =
          val ((emb n t).preimage H) (apply (T n) (ZFSet.pair r ζ)) := by
    intro t
    induction t with
    | zero =>
      intro ζ _ _ H hH
      have h := preimage_zero_eq (emb n 0) (hemb0 n) hH
      change val H (apply (T n) (ZFSet.pair r ζ)) = val ((emb n 0).preimage H) _
      rw [h]
    | succ t ih =>
      intro ζ hζ hζs H hH
      have h1 := hstep (n + t) r hr ζ hζ (hζs.mono P_tag (Nat.le_add_right n t)) H hH
      have h2 := ih ζ hζ hζs ((emb (n + t) 1).preimage H) ((emb (n + t) 1).preimage_isGeneric hH)
      have h3 := preimage_step_eq emb hcomm n t H
      exact h1.trans (h2.trans (congrArg (fun F ↦ val F (apply (T n) (ZFSet.pair r ζ))) h3))
  by_cases hξs : P_tag.InSliceUpTo n ξ
  · rw [P_tag.projTag_eq_of_inSlice n hξs]
    exact hstay k ξ hξ hξs G hG
  · have hproj : P_tag.projTag n ξ = P_tag.baseTag := by
      unfold TagPartition.projTag; simp [hξs]
    rw [hproj, hstay k P_tag.baseTag P_tag.baseTag_mem (P_tag.baseTag_inSlice n) G hG]
    rw [hT_base n r hr ((emb n k).preimage G) ((emb n k).preimage_isGeneric hG),
      hT_out n r hr ξ hξ hξs ((emb n k).preimage G) ((emb n k).preimage_isGeneric hG)]

/-! ### 2. Right-padding coherence of `BorelChoiceOp` -/

/-- Specialize `BorelChoiceOp.disagree_nonpos` to right-padding `n → n + k`:
if `R₂ ∈ borel V X (zfNat ((n + k) + l))` satisfies
`R₂(concatTuple (n + k) l u z) ↔ R₁(concatTuple n l (drop u) z)` for all
`u ∈ tuples V X (zfNat (n + k))` and `z ∈ B`, then
`{ u ∈ U^{n+k} | drop u ∈ Φ n R₁ ↔ u ∉ Φ (n + k) R₂ }` is NOT positive. -/
theorem BorelChoiceOp.padRight_disagree_nonpos {V : Set ZFSet.{u}} [TransitiveModel V]
    {X B 𝒞₀ R₁ R₂ : ZFSet.{u}} (hx : X ∈ V) {l n k : ℕ}
    (op : BorelChoiceOp V X l B 𝒞₀)
    (hR₁ : R₁ ∈ borel V X (zfNat (n + l)))
    (hR₂ : R₂ ∈ borel V X (zfNat ((n + k) + l)))
    (hagree : ∀ u ∈ tuples V X (zfNat (n + k)), ∀ z ∈ B,
      concatTuple n l (reindexTuple (n + k) n (Fin.castLE (Nat.le_add_right n k)) u) z ∈ R₁ ↔
      concatTuple (n + k) l u z ∈ R₂) :
    ¬ Positive V X (zfNat (n + k)) (ZFSet.sep (fun u ↦
      ¬ (reindexTuple (n + k) n (Fin.castLE (Nat.le_add_right n k)) u ∈ apply (op.Φ n) R₁ ↔
         u ∈ apply (op.Φ (n + k)) R₂)) (tuples V X (zfNat (n + k)))) := by
  have hid_eq : ∀ u ∈ tuples V X (zfNat (n + k)),
      reindexTuple (n + k) (n + k) id u = u := fun u hu ↦
    func_ext ((mem_tuples hx (zfNat_mem_omega (n + k))).mp
        (reindexTuple_mem_tuples hx id hu))
      ((mem_tuples hx (zfNat_mem_omega (n + k))).mp hu) fun idx hidx ↦ by
        obtain ⟨q, rfl⟩ := index_cases hidx
        exact apply_reindexTuple id u q
  have hdis := op.disagree_nonpos (hx := hx)
    (N := n + k) (m₁ := n) (m₂ := n + k)
    (Fin.castLE (Nat.le_add_right n k)) id hR₁ hR₂ (fun _ h ↦ h)
    fun u hu z hz ↦ by rw [hid_eq u hu]; exact hagree u hu z hz
  intro hp
  refine hdis (positive_mono hp fun u hu ↦ ?_)
  obtain ⟨hut, hne⟩ := ZFSet.mem_sep.mp hu
  exact ZFSet.mem_sep.mpr ⟨hut, by rwa [hid_eq u hut]⟩

/-! ### 3. Seeded `ω₁`-indexed family of `BorelChoiceOp`s -/

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_Vbt (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) :
    zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Pool of seedable lift requests: pairs `(zfNat m, R) ∈ reqFamilyPool V X l`
such that `R ∩ (U^m × B)` is positive in `U^{m+l}`. -/
def seedPool (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) (l : ℕ)
    (B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ R ∈ V, p = ZFSet.pair m R ∧
    ∃ ml ∈ V, ml = ordAdd m (zfNat l) ∧
    Positive V X ml (ZFSet.sep (fun t ↦
      ∃ z ∈ B, ∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd m q ∧ apply t mq = apply z q) R))
    (reqFamilyPool V X l)

/-- `seedPool` belongs to `V`. -/
theorem seedPool_mem {V : Set ZFSet.{u}} [TransitiveModel V] {X B : ZFSet.{u}}
    (hx : X ∈ V) (l : ℕ) (hBm : B ∈ V) :
    seedPool V X l B ∈ V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hpm : reqFamilyPool V X l ∈ V := reqFamilyPool_mem hx l
  have hlV : zfNat.{u} l ∈ V := zfNat_mem_Vbt V l
  have hpos := def_positive (V := V)
  have hadd := definable3_ordAdd (M := V)
  have hadd_eq : Definable3 V fun z α β ↦ z = ordAdd α β :=
    (hadd.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  let zcons (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u}
    | 0 => x
    | k + 1 => ρ k
  have hV : V.Nonempty := ⟨∅, empty_mem V⟩
  have hdef_R' : Definable3 V fun S R m ↦
      ∀ t ∈ V, t ∈ S ↔ t ∈ R ∧
        ∃ z ∈ B, ∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd m q ∧ apply t mq = apply z q := by
    have hq_body : DefinablePred V fun ρ ↦
        ∃ mq ∈ V, mq = ordAdd (ρ 4) (ρ 0) ∧ apply (ρ 2) mq = apply (ρ 1) (ρ 0) := by
      have h_app_eq : DefinablePred V fun ρ ↦
          apply (ρ 3) (ρ 0) = apply (ρ 2) (ρ 1) := by
        zfdef [def_app (V := V), app_mem (V := V)]
      have h1 : DefinablePred V fun ρ ↦
          ∃ mq ∈ V, mq = ordAdd (ρ 4) (ρ 0) ∧ apply (ρ 2) mq = apply (ρ 1) (ρ 0) := by
        have hm := hadd_eq.app (.var 0) (.var 5) (.var 1)
        have ha := h_app_eq.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | _ => 3)
        exact (DefinablePred.ex' (P := fun mq ρ ↦
            mq = ordAdd (ρ 4) (ρ 0) ∧ apply (ρ 2) mq = apply (ρ 1) (ρ 0))
          ((hm.and ha).of_iff fun ρ _ ↦ by
            simp only [Function.comp_apply])).of_iff fun _ _ ↦ Iff.rfl
      exact h1
    have hq_all : DefinablePred V fun ρ ↦
        ∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd (ρ 3) q ∧ apply (ρ 1) mq = apply (ρ 0) q :=
      (DefinablePred.all' (P := fun q ρ ↦
          q ∈ zfNat l → ∃ mq ∈ V, mq = ordAdd (ρ 3) q ∧ apply (ρ 1) mq = apply (ρ 0) q)
        (((DefinablePred.mem_const hlV 0).imp hq_body).of_iff fun _ _ ↦ Iff.rfl)).of_iff
          fun ρ _ ↦ ⟨fun h q hq ↦ h q (TransitiveModel.trans hlV hq) hq,
            fun h q _ hq ↦ h q hq⟩
    have hz_ex : DefinablePred V fun ρ ↦
        ∃ z ∈ B, ∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd (ρ 2) q ∧ apply (ρ 0) mq = apply z q :=
      (DefinablePred.ex' (P := fun z ρ ↦
          z ∈ B ∧ ∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd (ρ 2) q ∧ apply (ρ 0) mq = apply z q)
        (((DefinablePred.mem_const hBm 0).and hq_all).of_iff fun _ _ ↦ Iff.rfl)).of_iff
          fun _ _ ↦ ⟨fun ⟨z, _, hb, h⟩ ↦ ⟨z, hb, h⟩,
            fun ⟨z, hb, h⟩ ↦ ⟨z, TransitiveModel.trans hBm hb, hb, h⟩⟩
    exact (DefinablePred.all' (P := fun t ρ ↦ t ∈ ρ 0 ↔ t ∈ ρ 1 ∧
        ∃ z ∈ B, ∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd (ρ 2) q ∧ apply t mq = apply z q)
      (((DefinablePred.mem hV 0 1).iff ((DefinablePred.mem hV 0 2).and
        (hz_ex.reindex (fun | 0 => 0 | 1 => 1 | _ => 3)))).of_iff
        fun _ _ ↦ Iff.rfl)).of_iff fun _ _ ↦ Iff.rfl
  have hdef_p : Definable1 V fun p ↦
      ∃ m ∈ ZFSet.omega.{u}, ∃ R ∈ V, p = ZFSet.pair m R ∧
      ∃ ml ∈ V, ml = ordAdd m (zfNat l) ∧
      ∃ S ∈ V, (∀ t ∈ V, t ∈ S ↔ t ∈ R ∧
        ∃ z ∈ B, ∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd m q ∧ apply t mq = apply z q) ∧
      Positive V X ml S := by
    have _ := hx
    have h1 : Definable1 V fun p ↦
        ∃ m ∈ ZFSet.omega.{u}, ∃ R ∈ V, p = ZFSet.pair m R ∧
        ∃ ml ∈ V, ml = ordAdd m (zfNat l) ∧
        ∃ S ∈ V, (∀ t ∈ V, t ∈ S ↔ t ∈ R ∧
          ∃ z ∈ B, ∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd m q ∧ apply t mq = apply z q) ∧
        Positive V X ml S := by
      zfdef [hadd_eq, hdef_R', hpos]
    exact h1
  refine sep_mem_of_definable (hdef_p.of_iff fun ρ _ ↦
    exists_congr fun m ↦ and_congr_right fun hm ↦
    exists_congr fun R ↦ and_congr_right fun hRm ↦
    and_congr_right fun _ ↦
    exists_congr fun ml ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ ?_) hpm
  have hSm : ZFSet.sep (fun t ↦
      ∃ z ∈ B, ∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd m q ∧ apply t mq = apply z q) R ∈ V := by
    have hdm : m ∈ V := TransitiveModel.trans hω hm
    have hds : Definable1 V fun t ↦
        ∃ z ∈ B, ∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd m q ∧ apply t mq = apply z q := by
      zfdef [hadd_eq, def_app (V := V), app_mem (V := V)]
    exact sep_mem_of_definable hds hRm
  constructor
  · rintro ⟨S, hSV, hSiff, hp⟩
    have heq : S = ZFSet.sep (fun t ↦
        ∃ z ∈ B, ∀ q ∈ zfNat l, ∃ mq ∈ V, mq = ordAdd m q ∧ apply t mq = apply z q) R :=
      ZFSet.ext fun t ↦ by
        by_cases ht : t ∈ V
        · rw [hSiff t ht, ZFSet.mem_sep]
        · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans hSV h1)).elim,
            fun h1 ↦ (ht (TransitiveModel.trans hSm h1)).elim⟩
    exact heq ▸ hp
  · intro hp
    exact ⟨_, hSm, fun _ _ ↦ ZFSet.mem_sep, hp⟩

/-- Membership characterization of `seedPool`. -/
theorem mem_seedPool {V : Set ZFSet.{u}} [TransitiveModel V] {X B p : ZFSet.{u}}
    (hx : X ∈ V) {l : ℕ} (hBsub : B ⊆ tuples V X (zfNat l)) :
    p ∈ seedPool V X l B ↔ ∃ (m : ℕ) (R : ZFSet.{u}),
      R ∈ borel V X (zfNat (m + l)) ∧ p = ZFSet.pair (zfNat m) R ∧
      Positive V X (zfNat (m + l))
        (ZFSet.sep (fun t ↦ zfFinSeq l (fun q ↦ apply t (zfNat (m + q.val))) ∈ B) R) := by
  simp only [seedPool, ZFSet.mem_sep, mem_reqFamilyPool hx l]
  constructor
  · rintro ⟨⟨m, R, hR, rfl⟩, m', hm', R', -, he, ml, -, rfl, hp⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [ordAdd_zfNat] at hp
    refine ⟨m, R, hR, rfl, positive_mono hp fun t ht ↦ ?_⟩
    obtain ⟨htR, z, hzB, hall⟩ := ZFSet.mem_sep.mp ht
    refine ZFSet.mem_sep.mpr ⟨htR, ?_⟩
    have hzt := hBsub hzB
    have heq : zfFinSeq l (fun q ↦ apply t (zfNat (m + q.val))) = z :=
      func_ext (tuple_func fun q ↦ by
          obtain ⟨mq, -, rfl, hq⟩ := hall (zfNat q.val) (index_mem q)
          rw [ordAdd_zfNat] at hq
          rw [hq]
          exact apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega l)).mp hzt) (index_mem q))
        ((mem_tuples hx (zfNat_mem_omega l)).mp hzt) fun idx hidx ↦ by
          obtain ⟨q, rfl⟩ := index_cases hidx
          rw [tuple_apply _ q]
          obtain ⟨mq, -, rfl, hq⟩ := hall (zfNat q.val) (index_mem q)
          rwa [ordAdd_zfNat] at hq
    rwa [heq]
  · rintro ⟨m, R, hR, rfl, hp⟩
    refine ⟨⟨m, R, hR, rfl⟩, zfNat m, zfNat_mem_omega m, R,
      TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbt V (m + l))) hR, rfl,
      ordAdd (zfNat m) (zfNat l), ordAdd_mem (zfNat_mem_Vbt V m) (zfNat_mem_Vbt V l), rfl, ?_⟩
    rw [ordAdd_zfNat]
    refine positive_mono hp fun t ht ↦ ?_
    obtain ⟨htR, hzB⟩ := ZFSet.mem_sep.mp ht
    refine ZFSet.mem_sep.mpr ⟨htR, zfFinSeq l (fun q ↦ apply t (zfNat (m + q.val))), hzB, ?_⟩
    intro q hq
    obtain ⟨s, rfl⟩ := index_cases hq
    exact ⟨ordAdd (zfNat m) (zfNat s.val),
      ordAdd_mem (zfNat_mem_Vbt V m) (zfNat_mem_Vbt V s.val), rfl, by
        rw [ordAdd_zfNat, tuple_apply _ s]⟩

/-- An `aleph1In V`-indexed family of `BorelChoiceOp`s on a cone
`B ∈ positives V X (zfNat l)` covering every seedable lift request in
`seedPool V X l B`, packaged as an internal `V`-function `Φ_tab`. -/
structure BorelGuideLiftSeq (V : Set ZFSet.{u}) [TransitiveModel V]
    (X : ZFSet.{u}) (l : ℕ) (B : ZFSet.{u}) where
  /-- Internal request family `𝒞_r ∈ powersetIn V (reqFamilyPool V X l)` for each `r`. -/
  𝒞_tab : ZFSet.{u}
  /-- Membership of `𝒞_tab` in `V`. -/
  𝒞_tab_mem : 𝒞_tab ∈ V
  /-- Internal choice-operator table `Φ_tab` on `(r, m) ↦ Φ_r(m)`. -/
  Φ_tab : ZFSet.{u}
  /-- Membership of `Φ_tab` in `V`. -/
  Φ_tab_mem : Φ_tab ∈ V
  /-- `apply Φ_tab (r, zfNat m)` is a function `borel (m + l) → borel m`. -/
  Φ_func : ∀ r ∈ aleph1In V, ∀ m : ℕ,
    ZFSet.IsFunc (borel V X (zfNat (m + l))) (borel V X (zfNat m))
      (apply Φ_tab (ZFSet.pair r (zfNat m)))
  /-- Coherence across right-padding `n → n + k` (giving `g_r^{(n)} ⊆ g_r^{(n+k)}`). -/
  padRight_disagree_nonpos : ∀ r ∈ aleph1In V, ∀ {n k : ℕ} {R₁ R₂ : ZFSet.{u}},
    R₁ ∈ borel V X (zfNat (n + l)) →
    R₂ ∈ borel V X (zfNat ((n + k) + l)) →
    (∀ u ∈ tuples V X (zfNat (n + k)), ∀ z ∈ B,
      concatTuple n l (reindexTuple (n + k) n (Fin.castLE (Nat.le_add_right n k)) u) z ∈ R₁ ↔
      concatTuple (n + k) l u z ∈ R₂) →
    ¬ Positive V X (zfNat (n + k)) (ZFSet.sep (fun u ↦
      ¬ (reindexTuple (n + k) n (Fin.castLE (Nat.le_add_right n k)) u ∈
            apply (apply Φ_tab (ZFSet.pair r (zfNat n))) R₁ ↔
         u ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat (n + k)))) R₂))
      (tuples V X (zfNat (n + k))))
  /-- Disagreement of two codes `R₁, R₂` representing the same fiber on `U`. -/
  disagree_nonpos : ∀ r ∈ aleph1In V, ∀ {N m₁ m₂ : ℕ} (σ₁ : Fin m₁ → Fin N) (σ₂ : Fin m₂ → Fin N)
    {R₁ R₂ U : ZFSet.{u}},
    R₁ ∈ borel V X (zfNat (m₁ + l)) →
    R₂ ∈ borel V X (zfNat (m₂ + l)) →
    U ⊆ tuples V X (zfNat N) →
    (∀ u ∈ U, ∀ z ∈ B,
      concatTuple m₁ l (reindexTuple N m₁ σ₁ u) z ∈ R₁ ↔
      concatTuple m₂ l (reindexTuple N m₂ σ₂ u) z ∈ R₂) →
    ¬ Positive V X (zfNat N) (ZFSet.sep (fun u ↦
      ¬ (reindexTuple N m₁ σ₁ u ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat m₁))) R₁ ↔
         reindexTuple N m₂ σ₂ u ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat m₂))) R₂)) U)
  /-- At `m = 0`, `Φ_r(0)` defines a maximal `IsBorelUltra V X (zfNat l) B`. -/
  ultra_zero : ∀ r ∈ aleph1In V,
    IsBorelUltra V X (zfNat l) B
      (ZFSet.sep (fun A ↦ (∅ : ZFSet.{u}) ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat 0))) A)
        (ZFSet.sep (fun A ↦ A ⊆ B) (positives V X (zfNat l))))
  /-- Pointwise positivity of the chosen fiber at `u ∈ U^m`. -/
  pos_of_mem_Φ : ∀ r ∈ aleph1In V, ∀ {m : ℕ} {R u : ZFSet.{u}},
    R ∈ borel V X (zfNat (m + l)) → u ∈ tuples V X (zfNat m) →
    u ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat m))) R →
    Positive V X (zfNat l) (ZFSet.sep (fun z ↦ concatTuple m l u z ∈ R) B)
  /-- Pointwise membership of any code covering `u × B`. -/
  top_mem_Φ : ∀ r ∈ aleph1In V, ∀ {m : ℕ} {R u : ZFSet.{u}},
    R ∈ borel V X (zfNat (m + l)) → u ∈ tuples V X (zfNat m) →
    (∀ z ∈ B, concatTuple m l u z ∈ R) →
    u ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat m))) R
  /-- Pointwise closure under finite intersections on `u × B`. -/
  inter_mem_Φ : ∀ r ∈ aleph1In V, ∀ {m : ℕ} {R₁ R₂ R₃ u : ZFSet.{u}},
    R₁ ∈ borel V X (zfNat (m + l)) → R₂ ∈ borel V X (zfNat (m + l)) →
    R₃ ∈ borel V X (zfNat (m + l)) → u ∈ tuples V X (zfNat m) →
    u ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat m))) R₁ →
    u ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat m))) R₂ →
    (∀ z ∈ B, (concatTuple m l u z ∈ R₁ ∧ concatTuple m l u z ∈ R₂) →
      concatTuple m l u z ∈ R₃) →
    u ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat m))) R₃
  /-- Pointwise binary decision for any pair of codes covering `u × B`. -/
  decide_mem_Φ : ∀ r ∈ aleph1In V, ∀ {m : ℕ} {R₁ R₂ u : ZFSet.{u}},
    R₁ ∈ borel V X (zfNat (m + l)) → R₂ ∈ borel V X (zfNat (m + l)) →
    u ∈ tuples V X (zfNat m) →
    (∀ z ∈ B, concatTuple m l u z ∈ R₁ ∨ concatTuple m l u z ∈ R₂) →
    u ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat m))) R₁ ∨
    u ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat m))) R₂
  /-- Coverage: every seedable joint test `(m, R)` has a guide `r ∈ aleph1In V`
  and a positive Borel set `S₀ ∈ positives V X (zfNat m)` forcing
  `u ∈ apply (Φ_r m) R` on all `u ∈ S₀` outside a non-positive set. -/
  covers_seed : ∀ (m : ℕ) (R : ZFSet.{u}), R ∈ borel V X (zfNat (m + l)) →
    Positive V X (zfNat (m + l))
      (ZFSet.sep (fun t ↦ zfFinSeq l (fun q ↦ apply t (zfNat (m + q.val))) ∈ B) R) →
    ∃ r ∈ aleph1In V, ∃ S₀ ∈ positives V X (zfNat m),
      ¬ Positive V X (zfNat m)
        (ZFSet.sep (fun u ↦ u ∉ apply (apply Φ_tab (ZFSet.pair r (zfNat m))) R) S₀)

attribute [nolint defsWithUnderscore] BorelGuideLiftSeq.𝒞_tab BorelGuideLiftSeq.Φ_tab

/-- Set-theoretic `signedFiber` indexed directly by `m : ZFSet` (no `rank` needed). -/
private def signedFiberZF (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (l : ℕ) (m R Φ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ u ∈ tuples V X m,
    (∀ j ∈ m, apply u j = apply t j) ∧ (u ∈ Φ ↔ t ∈ R))
    (tuples V X (ordAdd m (zfNat l)))

private theorem signedFiberZF_zfNat {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hx : X ∈ V) (l m : ℕ) {R Φ : ZFSet.{u}} :
    signedFiberZF V X l (zfNat m) R Φ = signedFiber V X m l R Φ := by
  unfold signedFiberZF signedFiber liftParam
  rw [ordAdd_zfNat]
  refine ZFSet.ext fun t ↦ ?_
  simp only [ZFSet.mem_sep, ZFSet.mem_union, ZFSet.mem_inter, mem_neg]
  have htp_eq : ∀ u ∈ tuples V X (zfNat m),
      (∀ j ∈ zfNat m, apply u j = apply t j) →
      ∀ htt : t ∈ tuples V X (zfNat (m + l)),
      reindexTuple (m + l) m (takePrefix m l) t = u := fun u hu hagree htt ↦
    func_ext ((mem_tuples hx (zfNat_mem_omega m)).mp
        (reindexTuple_mem_tuples hx (takePrefix m l) htt))
      ((mem_tuples hx (zfNat_mem_omega m)).mp hu) fun idx hidx ↦ by
        obtain ⟨q, rfl⟩ := index_cases hidx
        rw [apply_reindexTuple]; exact (hagree (zfNat q.val) (index_mem q)).symm
  constructor
  · rintro ⟨htt, u, hu, hagree, hiff⟩
    have hpre := htp_eq u hu hagree htt
    by_cases htR : t ∈ R
    · exact .inl ⟨htR, htt, hpre.symm ▸ hiff.mpr htR⟩
    · exact .inr ⟨⟨htt, htR⟩, ⟨htt, fun h ↦ htR (hiff.mp (hpre ▸ h.2))⟩⟩
  · rintro (⟨htR, htt, hΦ⟩ | ⟨⟨htt, htR⟩, ⟨_, hnlp⟩⟩)
    · let u := reindexTuple (m + l) m (takePrefix m l) t
      have hu : u ∈ tuples V X (zfNat m) := reindexTuple_mem_tuples hx (takePrefix m l) htt
      refine ⟨htt, u, hu, fun j hj ↦ ?_, ⟨fun _ ↦ htR, fun _ ↦ hΦ⟩⟩
      obtain ⟨q, rfl⟩ := index_cases hj
      exact apply_reindexTuple (takePrefix m l) t q
    · let u := reindexTuple (m + l) m (takePrefix m l) t
      have hu : u ∈ tuples V X (zfNat m) := reindexTuple_mem_tuples hx (takePrefix m l) htt
      refine ⟨htt, u, hu, fun j hj ↦ ?_,
        ⟨fun h ↦ (hnlp ⟨htt, h⟩).elim, fun h ↦ (htR h).elim⟩⟩
      obtain ⟨q, rfl⟩ := index_cases hj
      exact apply_reindexTuple (takePrefix m l) t q

/-- Helper: second component of a Kuratowski pair in `V` lies in `V`. -/
private theorem pair_snd_mem_bt {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (h : ZFSet.pair a b ∈ V) : b ∈ V :=
  TransitiveModel.trans
    (TransitiveModel.trans h (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))

/-- Helper: first-order definability of `m ∈ ω ∧ S = signedFiberZF V X l m R Φ`. -/
private theorem def_signedFiber_eq_bt {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hx : X ∈ V) (l : ℕ) :
    DefinablePred V fun ρ ↦
      ρ 1 ∈ ZFSet.omega.{u} ∧ ρ 0 = signedFiberZF V X l (ρ 1) (ρ 2) (ρ 3) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hlV : zfNat.{u} l ∈ V := zfNat_mem_Vbt V l
  have hadd := definable3_ordAdd (M := V)
  have hadd_eq : Definable3 V fun z α β ↦ z = ordAdd α β :=
    (hadd.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hT := def_tuples_eq hx
  have hTm : ∀ a ∈ V, tuples V X a ∈ V := fun _ ha ↦ tuples_mem _ hx _ ha
  have _ := hω; have _ := hlV
  have hV : V.Nonempty := ⟨∅, empty_mem V⟩
  have hdef : DefinablePred V fun ρ ↦
      ρ 1 ∈ ZFSet.omega.{u} ∧
      ∃ ml ∈ V, ml = ordAdd (ρ 1) (zfNat l) ∧
      ∃ Tml ∈ V, Tml = tuples V X ml ∧
      ∀ t ∈ V, t ∈ ρ 0 ↔ t ∈ Tml ∧
        ∃ u ∈ tuples V X (ρ 1),
          (∀ j ∈ ρ 1, apply u j = apply t j) ∧ (u ∈ ρ 3 ↔ t ∈ ρ 2) := by
    have hu_body : DefinablePred V fun ρ ↦
        (∀ j ∈ ρ 2, apply (ρ 0) j = apply (ρ 1) j) ∧ (ρ 0 ∈ ρ 4 ↔ ρ 1 ∈ ρ 3) := by
      have happ_eq : DefinablePred V fun ρ ↦ apply (ρ 1) (ρ 0) = apply (ρ 2) (ρ 0) := by
        zfdef [def_app (V := V), app_mem (V := V)]
      have h1 : DefinablePred V fun ρ ↦ ∀ j ∈ ρ 2, apply (ρ 0) j = apply (ρ 1) j :=
        (DefinablePred.all' (P := fun j ρ ↦ j ∈ ρ 2 → apply (ρ 0) j = apply (ρ 1) j)
          (((DefinablePred.mem hV 0 3).imp happ_eq).of_iff fun _ _ ↦ Iff.rfl)).of_iff
          fun ρ hρ ↦ ⟨fun h j hj ↦ h j (TransitiveModel.trans (hρ 2) hj) hj,
            fun h j _ hj ↦ h j hj⟩
      exact h1.and ((DefinablePred.mem hV 0 4).iff (DefinablePred.mem hV 1 3))
    have h_ex_u : DefinablePred V fun ρ ↦
        ∃ u ∈ tuples V X (ρ 2),
          (∀ j ∈ ρ 2, apply u j = apply (ρ 0) j) ∧ (u ∈ ρ 4 ↔ ρ 0 ∈ ρ 3) := by
      have hTu : DefinablePred V fun ρ ↦ ∃ Tu ∈ V, Tu = tuples V X (ρ 2) ∧
          ∃ u ∈ Tu, (∀ j ∈ ρ 2, apply u j = apply (ρ 0) j) ∧ (u ∈ ρ 4 ↔ ρ 0 ∈ ρ 3) := by
        have h_u : DefinablePred V fun ρ ↦
            ρ 0 ∈ ρ 1 ∧ (∀ j ∈ ρ 4, apply (ρ 0) j = apply (ρ 2) j) ∧
              (ρ 0 ∈ ρ 6 ↔ ρ 2 ∈ ρ 5) :=
          (DefinablePred.mem hV 0 1).and
            ((hu_body.reindex (fun | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 5 | _ => 6)).of_iff
              fun _ _ ↦ Iff.rfl)
        exact (DefinablePred.ex' (P := fun Tu ρ ↦ Tu = tuples V X (ρ 2) ∧
            ∃ u ∈ Tu, (∀ j ∈ ρ 2, apply u j = apply (ρ 0) j) ∧ (u ∈ ρ 4 ↔ ρ 0 ∈ ρ 3))
          (((hT.app (.var 0) (.var 3)).and (DefinablePred.ex'
            (P := fun u ρ ↦ u ∈ ρ 0 ∧
              (∀ j ∈ ρ 3, apply u j = apply (ρ 1) j) ∧ (u ∈ ρ 5 ↔ ρ 1 ∈ ρ 4))
            (h_u.of_iff fun _ _ ↦ Iff.rfl))).of_iff fun ρ hρ ↦ by
            refine and_congr_right fun hTu ↦ exists_congr fun u ↦ ?_
            exact ⟨fun ⟨_, h1, h2, h3⟩ ↦ ⟨h1, h2, h3⟩,
              fun ⟨h1, h2, h3⟩ ↦ ⟨TransitiveModel.trans (hρ 0) h1, h1, h2, h3⟩⟩)).of_iff
          fun _ _ ↦ Iff.rfl
      exact hTu.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, he, u, hu, hrest⟩ ↦ ⟨u, he ▸ hu, hrest⟩,
         fun ⟨u, hu, hrest⟩ ↦ ⟨tuples V X (ρ 2), hTm _ (hρ 2), rfl, u, hu, hrest⟩⟩
    have h_inner : DefinablePred V fun ρ ↦
        ρ 0 = ordAdd (ρ 2) (zfNat l) ∧
        ∃ Tml ∈ V, Tml = tuples V X (ρ 0) ∧
          ∀ t ∈ V, t ∈ ρ 1 ↔ t ∈ Tml ∧
            ∃ u ∈ tuples V X (ρ 2), (∀ j ∈ ρ 2, apply u j = apply t j) ∧
              (u ∈ ρ 4 ↔ t ∈ ρ 3) :=
      (hadd_eq.app (.var 0) (.var 2) (.const hlV)).and
        (DefinablePred.ex' (P := fun Tml ρ ↦ Tml = tuples V X (ρ 0) ∧
          ∀ t ∈ V, t ∈ ρ 1 ↔ t ∈ Tml ∧
            ∃ u ∈ tuples V X (ρ 2), (∀ j ∈ ρ 2, apply u j = apply t j) ∧
              (u ∈ ρ 4 ↔ t ∈ ρ 3))
          ((hT.app (.var 0) (.var 1)).and
            (DefinablePred.all' (P := fun t ρ ↦ t ∈ ρ 2 ↔ t ∈ ρ 0 ∧
              ∃ u ∈ tuples V X (ρ 3), (∀ j ∈ ρ 3, apply u j = apply t j) ∧
                (u ∈ ρ 5 ↔ t ∈ ρ 4))
              (((DefinablePred.mem hV 0 3).iff
                ((DefinablePred.mem hV 0 1).and
                  (h_ex_u.reindex (fun | 0 => 0 | 1 => 1 | 2 => 4 | 3 => 5 | _ => 6)))).of_iff
                fun _ _ ↦ Iff.rfl))))
    exact ((DefinablePred.mem_const hω 1).and
      (DefinablePred.ex' (P := fun ml ρ ↦ ml = ordAdd (ρ 1) (zfNat l) ∧
        ∃ Tml ∈ V, Tml = tuples V X ml ∧
          ∀ t ∈ V, t ∈ ρ 0 ↔ t ∈ Tml ∧
            ∃ u ∈ tuples V X (ρ 1), (∀ j ∈ ρ 1, apply u j = apply t j) ∧
              (u ∈ ρ 3 ↔ t ∈ ρ 2))
        h_inner)).of_iff fun _ _ ↦ Iff.rfl
  exact hdef.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦ by
    have hmlV : ordAdd (ρ 1) (zfNat l) ∈ V := ordAdd_mem (hρ 1) hlV
    have hTmlV : tuples V X (ordAdd (ρ 1) (zfNat l)) ∈ V := hTm _ hmlV
    constructor
    · rintro ⟨ml, -, hml', Tml, hTml', hTeq, hall⟩
      have hTeq' : Tml = tuples V X (ordAdd (ρ 1) (zfNat l)) := by rw [hTeq, hml']
      rw [hTeq'] at hall
      refine ZFSet.ext fun t ↦ ?_
      by_cases htV : t ∈ V
      · rw [hall t htV, signedFiberZF, ZFSet.mem_sep]
      · exact ⟨fun h ↦ (htV (TransitiveModel.trans (hρ 0) h)).elim,
          fun h ↦ (htV (TransitiveModel.trans hTmlV (ZFSet.mem_sep.mp h).1)).elim⟩
    · intro hS
      rw [hS]
      exact ⟨ordAdd (ρ 1) (zfNat l), hmlV, rfl,
        tuples V X (ordAdd (ρ 1) (zfNat l)), hTmlV, rfl,
        fun t _ ↦ ZFSet.mem_sep⟩

/-- Helper: `zfFinSeq k f` inside `qSet` when `S ∈ borel V X (zfNat m)`. -/
private theorem borel_mem_qSet {V : Set ZFSet.{u}} [TransitiveModel V] {X S : ZFSet.{u}}
    (hx : X ∈ V) {m : ℕ} (hS : S ∈ borel V X (zfNat m)) :
    S ∈ powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hpowBP_m : powersetIn V (ZFSet.prod ZFSet.omega.{u} X) ∈ V :=
    powersetIn_mem (prod_mem hω hx)
  have hSm := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbt V m)) hS
  have hSs := borel_sub hx (zfNat_mem_Vbt V m) hS
  refine (mem_powersetIn hpowBP_m).mpr ⟨hSm, fun u hu ↦ ?_⟩
  have huf := (mem_tuples hx (zfNat_mem_omega m)).mp (hSs hu)
  have hum := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_Vbt V m)) (hSs hu)
  exact (mem_powersetIn (prod_mem hω hx)).mpr ⟨hum, fun z hz ↦ by
    obtain ⟨i, hi, x', hx', rfl⟩ := ZFSet.mem_prod.mp (huf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi, hx'⟩⟩

set_option linter.longDeclaration false in
/-- Construct a `BorelGuideLiftSeq` under `CHIn V` using `reqFamilyPool_size_aleph1`,
`exists_liftRequest_seed`, `exists_borelChoiceOp`, and `def_borelReqFIP_zero`. -/
theorem exists_borelGuideLiftSeq {V : Set ZFSet.{u}} [TransitiveModel V] {X B : ZFSet.{u}}
    (hCH : CHIn V) (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) (hsec : Sections V X)
    {l : ℕ} (hB : B ∈ positives V X (zfNat l))
    (hpos_ext_B : ∀ (r : ℕ) (S : ZFSet.{u}), S ∈ borel V X (zfNat (r + l)) →
      ∃ D₀ ∈ V, D₀ ⊆ X ∧ IsCountableIn V D₀ ∧
        ∀ x ∈ tuples V X (zfNat r),
          Positive V X (zfNat l) (ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) B) ↔
            ∃ y ∈ B, Distinct (zfNat l) y ∧
              CaptureVertices.Avoids (zfNat l) y D₀ ∧
              (∀ i ∈ zfNat r, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
              concatTuple r l x y ∈ S)
    (hpos_ext_swap : ∀ (m : ℕ) (R : ZFSet.{u}), R ∈ borel V X (zfNat (m + l)) →
      ∃ D₁ ∈ V, D₁ ⊆ X ∧ IsCountableIn V D₁ ∧
        ∀ z ∈ tuples V X (zfNat l),
          Positive V X (zfNat m)
            (ZFSet.sep (fun u ↦ concatTuple m l u z ∈ R) (tuples V X (zfNat m))) ↔
            ∃ u ∈ tuples V X (zfNat m), Distinct (zfNat m) u ∧
              CaptureVertices.Avoids (zfNat m) u D₁ ∧
              (∀ q ∈ zfNat l, ∀ i ∈ zfNat m, apply z q ≠ apply u i) ∧
              concatTuple m l u z ∈ R) :
    Nonempty (BorelGuideLiftSeq V X l B) := by
  have hBm : B ∈ V := TransitiveModel.trans (positives_mem hx (zfNat_mem_Vbt V l)) hB
  have hBsub : B ⊆ tuples V X (zfNat l) :=
    borel_sub hx (zfNat_mem_Vbt V l) (mem_positives.mp hB).1
  have hB0_mem : ZFSet.pair (zfNat 0) B ∈ seedPool V X l B :=
    (mem_seedPool hx hBsub).mpr ⟨0, B, by simpa [Nat.zero_add] using (mem_positives.mp hB).1, rfl,
      positive_mono (by simpa [Nat.zero_add] using (mem_positives.mp hB).2) fun t ht ↦ by
        refine ZFSet.mem_sep.mpr ⟨ht, ?_⟩
        have heq : zfFinSeq l (fun q ↦ apply t (zfNat (0 + q.val))) = t :=
          func_ext (tuple_func fun q ↦ by
              simpa [Nat.zero_add] using
                apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega l)).mp (hBsub ht))
                  (index_mem q))
            ((mem_tuples hx (zfNat_mem_omega l)).mp (hBsub ht)) fun idx hidx ↦ by
              obtain ⟨q, rfl⟩ := index_cases hidx
              simp only [tuple_apply, Nat.zero_add]
        rwa [heq]⟩
  have hpool_m : reqFamilyPool V X l ∈ V := reqFamilyPool_mem hx l
  have hpool_inj := reqFamilyPool_size_aleph1 hCH hx l
  have hseed_m : seedPool V X l B ∈ V := seedPool_mem hx l hBm
  obtain ⟨e, hem, hef, he_surj⟩ : ∃ e ∈ V,
      ZFSet.IsFunc (aleph1In V) (seedPool V X l B) e ∧
      ∀ p ∈ seedPool V X l B, ∃ r ∈ aleph1In V, apply e r = p := by
    obtain ⟨f, hfm, hfi⟩ := hpool_inj
    have hdef_e : Definable2 V fun r p ↦
        (ZFSet.pair p r ∈ f ∧ p ∈ seedPool V X l B) ∨
        ((¬ ∃ q ∈ seedPool V X l B, ZFSet.pair q r ∈ f) ∧ p = ZFSet.pair (zfNat 0) B) := by
      have _ := hfm; have _ := hseed_m
      have _ : ZFSet.pair (zfNat 0) B ∈ V := TransitiveModel.trans hseed_m hB0_mem
      zfdef
    let e := ZFSet.pairSep (fun r p ↦
        (ZFSet.pair p r ∈ f ∧ p ∈ seedPool V X l B) ∨
        ((¬ ∃ q ∈ seedPool V X l B, ZFSet.pair q r ∈ f) ∧ p = ZFSet.pair (zfNat 0) B))
      (aleph1In V) (seedPool V X l B)
    have hem' : e ∈ V := pairSep_mem hdef_e aleph1In_mem hseed_m
    have hef' : ZFSet.IsFunc (aleph1In V) (seedPool V X l B) e :=
      ⟨Filling.pairSep_subset, fun r hr ↦ by
        by_cases h : ∃ q ∈ seedPool V X l B, ZFSet.pair q r ∈ f
        · obtain ⟨q, hq, hqr⟩ := h
          refine ⟨q, Filling.pair_mem_pairSep.mpr ⟨hr, hq, .inl ⟨hqr, hq⟩⟩, fun p hp ↦ ?_⟩
          rcases (Filling.pair_mem_pairSep.mp hp).2.2 with ⟨hpr, _⟩ | ⟨hn, _⟩
          · exact hfi.2 p (ZFSet.sep_subset (Filling.pair_mem_pairSep.mp hp).2.1)
              q (ZFSet.sep_subset hq) r hr hpr hqr
          · exact (hn ⟨q, hq, hqr⟩).elim
        · refine ⟨ZFSet.pair (zfNat 0) B,
            Filling.pair_mem_pairSep.mpr ⟨hr, hB0_mem, .inr ⟨h, rfl⟩⟩, fun p hp ↦ ?_⟩
          rcases (Filling.pair_mem_pairSep.mp hp).2.2 with ⟨hpr, hpS⟩ | ⟨_, rfl⟩
          · exact (h ⟨p, hpS, hpr⟩).elim
          · rfl⟩
    refine ⟨e, hem', hef', fun p hp ↦ ?_⟩
    let r := apply f p
    have hrm : r ∈ aleph1In V := apply_mem_codomain hfi.1 (ZFSet.sep_subset hp)
    exact ⟨r, hrm, apply_eq_of_mem (isFunction_of_isFunc hef')
      (Filling.pair_mem_pairSep.mpr ⟨hrm, hp,
        .inl ⟨CaptureVertices.graph hfi.1 (ZFSet.sep_subset hp), hp⟩⟩)⟩
  let alg := borelConeAlg hx hreals hsec hBm hBsub hpos_ext_B (mem_positives.mp hB).1
  have hdef_fip := def_borelReqFIP_zero hx hreals hsec hBm hBsub hpos_ext_B (mem_positives.mp hB).1
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hlV : zfNat.{u} l ∈ V := zfNat_mem_Vbt V l
  have hdef_sf_base := def_signedFiber_eq_bt hx l
  let sfRel (S t : ZFSet.{u}) : Prop :=
    ∃ m ∈ ZFSet.omega.{u}, ∃ R ∈ V, ∃ Φ ∈ V,
      t = ZFSet.pair m (ZFSet.pair R Φ) ∧ S = signedFiberZF V X l m R Φ
  have hdef_sf : Definable2 V sfRel := by
    have _ := hω
    have h4 : DefinablePred V fun ρ ↦
        ρ 0 ∈ ZFSet.omega.{u} ∧ ρ 1 = signedFiberZF V X l (ρ 0) (ρ 2) (ρ 3) :=
      (hdef_sf_base.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | _ => 3)).of_iff fun _ _ ↦ Iff.rfl
    have h1 : Definable2 V fun S t ↦
        ∃ m ∈ ZFSet.omega.{u}, ∃ R ∈ V, ∃ Φ ∈ V,
          t = ZFSet.pair m (ZFSet.pair R Φ) ∧
          (m ∈ ZFSet.omega.{u} ∧ S = signedFiberZF V X l m R Φ) := by
      have happ := h4.reindex (fun | 0 => 2 | 1 => 3 | 2 => 1 | _ => 0)
      exact (DefinablePred.ex' (P := fun m ρ ↦ m ∈ ZFSet.omega.{u} ∧
          ∃ R ∈ V, ∃ Φ ∈ V,
            ρ 1 = ZFSet.pair m (ZFSet.pair R Φ) ∧
            (m ∈ ZFSet.omega.{u} ∧ ρ 0 = signedFiberZF V X l m R Φ))
        ((DefinablePred.mem_const hω 0).and
          (DefinablePred.ex' (P := fun R ρ ↦
            ∃ Φ ∈ V, ρ 2 = ZFSet.pair (ρ 0) (ZFSet.pair R Φ) ∧
              (ρ 0 ∈ ZFSet.omega.{u} ∧ ρ 1 = signedFiberZF V X l (ρ 0) R Φ))
            (DefinablePred.ex' (P := fun Φ ρ ↦
              ρ 3 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 0) Φ) ∧
                (ρ 1 ∈ ZFSet.omega.{u} ∧ ρ 2 = signedFiberZF V X l (ρ 1) (ρ 0) Φ))
              ((by zfdef : DefinablePred V fun ρ ↦
                  ρ 4 = ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0))).and
                (happ.of_iff fun _ _ ↦ by
                  dsimp only [Function.comp_apply]; exact Iff.rfl)))))).of_iff
        fun _ _ ↦ exists_congr fun m ↦
          ⟨fun ⟨_, hm, h⟩ ↦ ⟨hm, h⟩,
           fun ⟨hm, h⟩ ↦ ⟨TransitiveModel.trans hω hm, hm, h⟩⟩
    exact h1.of_iff fun _ _ ↦
      exists_congr fun _ ↦ and_congr_right fun hm ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hm, h⟩⟩
  let qSet := powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X))
  have hpowBP_m : powersetIn V (ZFSet.prod ZFSet.omega.{u} X) ∈ V :=
    powersetIn_mem (prod_mem hω hx)
  have hqSet_m : qSet ∈ V := powersetIn_mem hpowBP_m
  let cCod := powersetIn V (reqFamilyPool V X l)
  have hcCod_m : cCod ∈ V := powersetIn_mem hpool_m
  -- First-order definable predicate for choosing `(𝒞_r, S₀_r)`.
  let GoodR (r q : ZFSet.{u}) : Prop :=
    ∃ 𝒞 ∈ cCod, ∃ S₀ ∈ qSet, q = ZFSet.pair 𝒞 S₀ ∧
      (𝒞 ⊆ reqFamilyPool V X l ∧ BorelReqFIP alg 0 𝒞) ∧
      (∀ m ∈ ZFSet.omega.{u}, ∀ R ∈ V, R ∈ borel V X (ordAdd m (zfNat l)) →
        ∃ Φ ∈ V, Φ ∈ borel V X m ∧ ∃ S ∈ V,
          sfRel S (ZFSet.pair m (ZFSet.pair R Φ)) ∧
          ZFSet.pair m S ∈ 𝒞) ∧
      (∃ m ∈ ZFSet.omega.{u}, ∃ R ∈ V, apply e r = ZFSet.pair m R ∧
        (S₀ ∈ borel V X m ∧ Positive V X m S₀) ∧
        ∀ Φ ∈ V, Φ ∈ borel V X m → ∀ S ∈ V,
          sfRel S (ZFSet.pair m (ZFSet.pair R Φ)) →
          ZFSet.pair m S ∈ 𝒞 →
          ∃ D ∈ V, (∀ u ∈ V, u ∈ D ↔ u ∈ S₀ ∧ u ∉ Φ) ∧ ¬ Positive V X m D)
  have hGoodR_def : Definable2 V GoodR := by
    have _ := hcCod_m; have _ := hqSet_m; have _ := hem; have _ := hω; have _ := hpool_m
    have _ := hlV
    have hpos := def_positive (V := V)
    have hB_def := def_borel (V := V)
    have hadd := definable3_ordAdd (M := V)
    have hadd_eq : Definable3 V fun z α β ↦ z = ordAdd α β :=
      (hadd.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    have hB_add : Definable3 V fun R m X' ↦ R ∈ borel V X' (ordAdd m (zfNat l)) := by
      have h1 : Definable3 V fun R m X' ↦
          ∃ ml ∈ V, ml = ordAdd m (zfNat l) ∧ ∃ Bml ∈ V, Bml = borel V X' ml ∧ R ∈ Bml := by
        zfdef [hadd_eq, hB_def]
      exact h1.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, he1, _, _, he2, hR⟩ ↦ by rw [he2, he1] at hR; exact hR,
         fun hR ↦ ⟨ordAdd (ρ 1) (zfNat l), ordAdd_mem (hρ 1) hlV, rfl,
           borel V (ρ 2) (ordAdd (ρ 1) (zfNat l)),
           borel_mem _ (hρ 2) _ (ordAdd_mem (hρ 1) hlV), rfl, hR⟩⟩
    have hB_m : Definable2 V fun R m ↦ R ∈ borel V X m := by
      have h1 : Definable2 V fun R m ↦ ∃ Bm ∈ V, Bm = borel V X m ∧ R ∈ Bm := by
        zfdef [hB_def]
      exact h1.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, he, hR⟩ ↦ by rwa [he] at hR,
         fun hR ↦ ⟨borel V X (ρ 1), borel_mem _ hx _ (hρ 1), rfl, hR⟩⟩
    have hdiff_def : Definable3 V fun D Φ S₀ ↦
        ∀ u ∈ V, u ∈ D ↔ u ∈ S₀ ∧ u ∉ Φ := by zfdef
    have hB_add' : Definable2 V fun R m ↦ R ∈ borel V X (ordAdd m (zfNat l)) :=
      (hB_add.app (.var 0) (.var 1) (.const hx)).of_iff fun _ _ ↦ Iff.rfl
    have hpair_mem : ∀ a ∈ V, ∀ b ∈ V, ZFSet.pair a b ∈ V := fun _ ha _ hb ↦ pair_mem ha hb
    zfdef [hdef_fip, hB_add', hB_m, hdef_sf, def_app (V := V), app_mem (V := V),
      hdiff_def, hpos, hpair_mem]
  obtain ⟨sel, hsel_m, hsel_f, hsel_spec⟩ :=
    exists_selector_of_definable aleph1In_mem (prod_mem hcCod_m hqSet_m) hGoodR_def fun r hr ↦ by
      obtain ⟨m, R, hR, heq, hRpos⟩ := (mem_seedPool hx hBsub).mp (apply_mem_codomain hef hr)
      obtain ⟨𝒞₀, h𝒞₀m, h𝒞₀c, h𝒞₀sub, S₀, hS₀, h𝒞₀fip, hcov⟩ :=
        exists_liftRequest_seed hx hreals hsec hB hR hRpos hpos_ext_B (hpos_ext_swap m R hR)
      obtain ⟨op⟩ := exists_borelChoiceOp hCH hx hreals hsec hB hpos_ext_B
        h𝒞₀m h𝒞₀c h𝒞₀sub h𝒞₀fip
      have hS₀q : S₀ ∈ qSet := borel_mem_qSet hx (mem_positives.mp hS₀).1
      have h𝒞c : op.𝒞 ∈ cCod := (mem_powersetIn hpool_m).mpr ⟨op.𝒞_mem, op.𝒞_sub_pool⟩
      have h0t : (∅ : ZFSet.{u}) ∈ tuples V X (zfNat 0) :=
        (mem_tuples hx (zfNat_mem_omega 0)).mpr
          ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
           fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
      have h𝒞_fip' : BorelReqFIP alg 0 op.𝒞 :=
        ⟨fun p hp ↦ by
            obtain ⟨k, Q, hQ, rfl⟩ := (mem_reqFamilyPool hx l).mp (op.𝒞_sub_pool hp)
            exact ⟨k, Q, by simpa [Nat.zero_add] using hQ, rfl⟩,
          fun s hs a ha ↦ by
          have ha0 : a = ∅ := ZFSet.ext fun w ↦ ⟨fun hw ↦ by
              obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp
                (((mem_tuples hx (zfNat_mem_omega 0)).mp ha).1 hw)
              exact (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim,
            fun hw ↦ (ZFSet.notMem_empty w hw).elim⟩
          subst ha0
          refine positive_mono (op.𝒞_fip s hs) fun z hz ↦ ?_
          obtain ⟨hzB, hall⟩ := ZFSet.mem_sep.mp hz
          have hcz : concatTuple 0 l ∅ z = z := by
            have hcf : ZFSet.IsFunc (zfNat l) X (concatTuple 0 l ∅ z) := by
              simpa [Nat.zero_add] using
                (mem_tuples hx (zfNat_mem_omega (0 + l))).mp
                  (concatTuple_mem_tuples hx h0t (hBsub hzB))
            refine func_ext hcf ((mem_tuples hx (zfNat_mem_omega l)).mp (hBsub hzB))
              fun idx hidx ↦ ?_
            obtain ⟨q, rfl⟩ := index_cases hidx
            change apply (zfFinSeq (0 + l) fun w : Fin (0 + l) ↦
              if w.val < 0 then apply ∅ (zfNat w.val) else apply z (zfNat (w.val - 0)))
              (zfNat q.val) = _
            have hq' : (⟨q.val, by omega⟩ : Fin (0 + l)).val = q.val := rfl
            rw [← hq', tuple_apply _ ⟨q.val, by omega⟩]; simp
          have htail : (zfFinSeq l fun i ↦ apply (concatTuple 0 l ∅ z) (zfNat (0 + i.val))) =
              z := by
            rw [hcz]
            exact func_ext (tuple_func fun i ↦
                apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega l)).mp (hBsub hzB))
                  (by simp only [zero_add]; exact index_mem i))
              ((mem_tuples hx (zfNat_mem_omega l)).mp (hBsub hzB)) fun idx hidx ↦ by
                obtain ⟨q, rfl⟩ := index_cases hidx; rw [tuple_apply _ q]; simp
          refine ZFSet.mem_sep.mpr ⟨hzB, ZFSet.mem_sep.mpr
            ⟨by simpa [Nat.zero_add, hcz] using hBsub hzB, fun e' he' ↦ ?_⟩⟩
          have h0u : concatTuple 0 e'.1 ∅ e'.2.2 = e'.2.2 := by
            have hcf : ZFSet.IsFunc (zfNat e'.1) X (concatTuple 0 e'.1 ∅ e'.2.2) := by
              simpa [Nat.zero_add] using
                (mem_tuples hx (zfNat_mem_omega (0 + e'.1))).mp
                  (concatTuple_mem_tuples hx h0t (hs e' he').2)
            refine func_ext hcf ((mem_tuples hx (zfNat_mem_omega e'.1)).mp (hs e' he').2)
              fun idx hidx ↦ ?_
            obtain ⟨q, rfl⟩ := index_cases hidx
            change apply (zfFinSeq (0 + e'.1) fun w : Fin (0 + e'.1) ↦
              if w.val < 0 then apply ∅ (zfNat w.val) else apply e'.2.2 (zfNat (w.val - 0)))
              (zfNat q.val) = _
            have hq' : (⟨q.val, by omega⟩ : Fin (0 + e'.1)).val = q.val := rfl
            rw [← hq', tuple_apply _ ⟨q.val, by omega⟩]; simp
          rw [h0u, htail]; simpa [Nat.zero_add] using hall e' he'⟩
      refine ⟨ZFSet.pair op.𝒞 S₀, ZFSet.pair_mem_prod.mpr ⟨h𝒞c, hS₀q⟩,
        op.𝒞, h𝒞c, S₀, hS₀q, rfl, ⟨op.𝒞_sub_pool, h𝒞_fip'⟩, ?_, ?_⟩
      · intro mv hmv R' _ hR'
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hmv
        rw [ordAdd_zfNat] at hR'
        let Φ' := apply (op.Φ k) R'
        have hΦ'b : Φ' ∈ borel V X (zfNat k) := apply_mem_codomain (op.Φ_func k) hR'
        have hΦ'm : Φ' ∈ V := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbt V k)) hΦ'b
        have hsf_mem : ZFSet.pair (zfNat k) (signedFiber V X k l R' Φ') ∈ op.𝒞 :=
          op.𝒞_has k R' hR'
        exact ⟨Φ', hΦ'm, hΦ'b, signedFiber V X k l R' Φ',
          pair_snd_mem_bt (TransitiveModel.trans op.𝒞_mem hsf_mem),
          ⟨zfNat k, zfNat_mem_omega k, R',
            TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbt V (k + l))) hR',
            Φ', hΦ'm, rfl, (signedFiberZF_zfNat hx l k).symm⟩,
          hsf_mem⟩
      · refine ⟨zfNat m, zfNat_mem_omega m, R,
          TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbt V (m + l))) hR, heq,
          mem_positives.mp hS₀, ?_⟩
        intro Φ' hΦ'm hΦ'b S' _ ⟨m₁, _, R₁, _, Φ₁, _, hpe, hS'eq⟩ hS'in
        obtain ⟨hm1, hrp1⟩ := ZFSet.pair_inj.mp hpe
        obtain ⟨hr1, hφ1⟩ := ZFSet.pair_inj.mp hrp1
        subst hm1 hr1 hφ1
        rw [signedFiberZF_zfNat hx l m] at hS'eq
        subst hS'eq
        have hS₀m := TransitiveModel.trans (positives_mem hx (zfNat_mem_Vbt V m)) hS₀
        have hDm : ZFSet.sep (fun u ↦ u ∉ Φ') S₀ ∈ V := by
          have hd : Definable1 V fun u ↦ u ∉ Φ' := by zfdef
          exact sep_mem_of_definable hd hS₀m
        refine ⟨ZFSet.sep (fun u ↦ u ∉ Φ') S₀, hDm, fun u _ ↦ ZFSet.mem_sep, fun hpos_bad ↦ ?_⟩
        have hS₀s := borel_sub hx (zfNat_mem_Vbt V m) (mem_positives.mp hS₀).1
        -- Compare `Φ'` with `apply (op.Φ m) R` via `op.𝒞_fip`.
        have hdiff_sub : ZFSet.sep (fun u ↦ u ∉ Φ') S₀ ⊆
            ZFSet.sep (fun u ↦ u ∉ apply (op.Φ m) R) S₀ ∪
            ZFSet.sep (fun u ↦ u ∈ apply (op.Φ m) R ∧ u ∉ Φ') S₀ := fun u hu ↦ by
          obtain ⟨huS, huΦ'⟩ := ZFSet.mem_sep.mp hu
          by_cases h1 : u ∈ apply (op.Φ m) R
          · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨huS, h1, huΦ'⟩))
          · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨huS, h1⟩))
        have hdis_nonpos : ¬ Positive V X (zfNat m)
            (ZFSet.sep (fun u ↦ u ∈ apply (op.Φ m) R ∧ u ∉ Φ') S₀) := fun hpd ↦ by
          obtain ⟨u, _, _, _, hu⟩ := hpd ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
          obtain ⟨huS, h1, h2⟩ := ZFSet.mem_sep.mp hu
          have hut := hS₀s huS
          have hfp := op.𝒞_fip
            [⟨m, signedFiber V X m l R (apply (op.Φ m) R), u⟩,
             ⟨m, signedFiber V X m l R Φ', u⟩] fun e he ↦ by
              simp only [List.mem_cons, List.mem_nil_iff, or_false] at he
              rcases he with rfl | rfl
              · exact ⟨op.𝒞_has m R hR, hut⟩
              · exact ⟨hS'in, hut⟩
          obtain ⟨z, _, _, _, hz⟩ := hfp ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
          obtain ⟨hzB, hall⟩ := ZFSet.mem_sep.mp hz
          have hm1 := hall ⟨m, signedFiber V X m l R (apply (op.Φ m) R), u⟩ (by simp)
          have hm2 := hall ⟨m, signedFiber V X m l R Φ', u⟩ (by simp)
          dsimp only at hm1 hm2
          rw [mem_signedFiber_concat hx hut (hBsub hzB)] at hm1 hm2
          exact h2 (hm2.mpr (hm1.mp h1))
        have hcov_bad := hcov op
        have hunion_nonpos : ∀ A₁ A₂ : ZFSet.{u},
            ¬ Positive V X (zfNat m) A₁ → ¬ Positive V X (zfNat m) A₂ →
            ¬ Positive V X (zfNat m) (A₁ ∪ A₂) := by
          intro A₁ A₂ hn1 hn2 hpu
          simp only [Positive] at hn1 hn2 hpu
          push Not at hn1 hn2
          obtain ⟨D₁, hD₁m, hD₁X, hD₁c, hno₁⟩ := hn1
          obtain ⟨D₂, hD₂m, hD₂X, hD₂c, hno₂⟩ := hn2
          obtain ⟨u, hut, hud, hua, huU⟩ := hpu (D₁ ∪ D₂) (union_mem hD₁m hD₂m)
            (fun w hw ↦ (ZFSet.mem_union.mp hw).elim (hD₁X ·) (hD₂X ·))
            (isCountableIn_union hD₁m hD₂m hD₁c hD₂c)
          rcases ZFSet.mem_union.mp huU with h1 | h2
          · exact hno₁ u hut hud (fun i hi hmem ↦ hua i hi (ZFSet.mem_union.mpr (.inl hmem))) h1
          · exact hno₂ u hut hud (fun i hi hmem ↦ hua i hi (ZFSet.mem_union.mpr (.inr hmem))) h2
        exact hunion_nonpos _ _ hcov_bad hdis_nonpos (positive_mono hpos_bad hdiff_sub)
  -- Extract `𝒞_tab` and build `Φ_tab` by one internal selector on `aleph1In V × reqFamilyPool`.
  have h𝒞_tab_def : Definable2 V fun r 𝒞 ↦ ∃ S₀ ∈ V, apply sel r = ZFSet.pair 𝒞 S₀ := by
    have _ := hsel_m
    zfdef [def_app (V := V), app_mem (V := V)]
  let 𝒞_tab := ZFSet.pairSep (fun r 𝒞 ↦ ∃ S₀ ∈ V, apply sel r = ZFSet.pair 𝒞 S₀)
    (aleph1In V) cCod
  have h𝒞_tab_m : 𝒞_tab ∈ V := pairSep_mem h𝒞_tab_def aleph1In_mem hcCod_m
  have h𝒞_tab_f : ZFSet.IsFunc (aleph1In V) cCod 𝒞_tab :=
    ⟨Filling.pairSep_subset, fun r hr ↦ by
      obtain ⟨𝒞, h𝒞, S₀, _, heq, -, -, -⟩ := hsel_spec r hr
      refine ⟨𝒞, Filling.pair_mem_pairSep.mpr ⟨hr, h𝒞, S₀,
        pair_snd_mem_bt (heq ▸ TransitiveModel.trans (prod_mem hcCod_m hqSet_m)
          (apply_mem_codomain hsel_f hr)), heq⟩, fun 𝒞' h𝒞' ↦ ?_⟩
      obtain ⟨_, _, S₀', _, heq'⟩ := Filling.pair_mem_pairSep.mp h𝒞'
      exact (ZFSet.pair_inj.mp (heq'.symm.trans heq)).1⟩
  have h𝒞_app : ∀ r ∈ aleph1In V, ∃ S₀ ∈ qSet,
      apply sel r = ZFSet.pair (apply 𝒞_tab r) S₀ ∧
      (apply 𝒞_tab r ⊆ reqFamilyPool V X l ∧ BorelReqFIP alg 0 (apply 𝒞_tab r)) ∧
      (∀ m ∈ ZFSet.omega.{u}, ∀ R ∈ V, R ∈ borel V X (ordAdd m (zfNat l)) →
        ∃ Φ ∈ V, Φ ∈ borel V X m ∧ ∃ S ∈ V,
          sfRel S (ZFSet.pair m (ZFSet.pair R Φ)) ∧
          ZFSet.pair m S ∈ apply 𝒞_tab r) ∧
      (∃ m ∈ ZFSet.omega.{u}, ∃ R ∈ V, apply e r = ZFSet.pair m R ∧
        (S₀ ∈ borel V X m ∧ Positive V X m S₀) ∧
        ∀ Φ ∈ V, Φ ∈ borel V X m → ∀ S ∈ V,
          sfRel S (ZFSet.pair m (ZFSet.pair R Φ)) →
          ZFSet.pair m S ∈ apply 𝒞_tab r →
          ∃ D ∈ V, (∀ u ∈ V, u ∈ D ↔ u ∈ S₀ ∧ u ∉ Φ) ∧ ¬ Positive V X m D) := by
    intro r hr
    obtain ⟨𝒞, h𝒞, S₀, hS₀q, heq, h1, h2, h3⟩ := hsel_spec r hr
    have happ : apply 𝒞_tab r = 𝒞 := apply_eq_of_mem (isFunction_of_isFunc h𝒞_tab_f)
      (Filling.pair_mem_pairSep.mpr ⟨hr, h𝒞, S₀, TransitiveModel.trans hqSet_m hS₀q, heq⟩)
    exact ⟨S₀, hS₀q, happ ▸ heq, happ ▸ h1, happ ▸ h2, happ ▸ h3⟩
  -- Pick `Φ ∈ qSet` internally for every `(r, (m, R)) ∈ aleph1In V × reqFamilyPool V X l`.
  let dAll := ZFSet.prod (aleph1In V) (reqFamilyPool V X l)
  have hdAll_m : dAll ∈ V := prod_mem aleph1In_mem hpool_m
  let GoodΦ (p Φ : ZFSet.{u}) : Prop :=
    ∃ r ∈ aleph1In V, ∃ m ∈ ZFSet.omega.{u}, ∃ R ∈ V,
      p = ZFSet.pair r (ZFSet.pair m R) ∧ Φ ∈ borel V X m ∧
      ∃ S ∈ V, sfRel S (ZFSet.pair m (ZFSet.pair R Φ)) ∧
        ZFSet.pair m S ∈ apply 𝒞_tab r
  have hGoodΦ_def : Definable2 V GoodΦ := by
    have _ := h𝒞_tab_m; have _ := hω; have _ : aleph1In V ∈ V := aleph1In_mem
    have hB_def := def_borel (V := V)
    have hB_m : Definable2 V fun R m ↦ R ∈ borel V X m := by
      have h1 : Definable2 V fun R m ↦ ∃ Bm ∈ V, Bm = borel V X m ∧ R ∈ Bm := by
        zfdef [hB_def]
      exact h1.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, he, hR⟩ ↦ by rwa [he] at hR,
         fun hR ↦ ⟨borel V X (ρ 1), borel_mem _ hx _ (hρ 1), rfl, hR⟩⟩
    have hpair_mem : ∀ a ∈ V, ∀ b ∈ V, ZFSet.pair a b ∈ V := fun _ ha _ hb ↦ pair_mem ha hb
    zfdef [hB_m, hdef_sf, def_app (V := V), app_mem (V := V), hpair_mem]
  obtain ⟨ψ, hψ_m, hψ_f, hψ_spec⟩ :=
    exists_selector_of_definable hdAll_m hqSet_m hGoodΦ_def fun p hp ↦ by
      obtain ⟨r, hr, q, hq, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨m, R, hR, rfl⟩ := (mem_reqFamilyPool hx l).mp hq
      obtain ⟨_, _, _, _, h2, -⟩ := h𝒞_app r hr
      have hR' : R ∈ borel V X (ordAdd (zfNat m) (zfNat l)) := by rwa [ordAdd_zfNat]
      obtain ⟨Φ, hΦm, hΦb, S, hSm, hsf, hmem⟩ := h2 (zfNat m) (zfNat_mem_omega m) R
        (TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbt V (m + l))) hR) hR'
      exact ⟨Φ, borel_mem_qSet hx hΦb, r, hr, zfNat m, zfNat_mem_omega m, R,
        TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbt V (m + l))) hR,
        rfl, hΦb, S, hSm, hsf, hmem⟩
  -- Assemble `Φ_tab` mapping `(r, zfNat m)` to the function `R ↦ apply ψ (r, (zfNat m, R))`.
  let fCod := powersetIn V (ZFSet.prod qSet qSet)
  have hfCod_m : fCod ∈ V := powersetIn_mem (prod_mem hqSet_m hqSet_m)
  let domTab := ZFSet.prod (aleph1In V) ZFSet.omega.{u}
  have hdomTab_m : domTab ∈ V := prod_mem aleph1In_mem hω
  have hΦ_tab_def : Definable2 V fun rm f ↦
      ∃ r ∈ aleph1In V, ∃ m ∈ ZFSet.omega.{u}, rm = ZFSet.pair r m ∧
        ∃ ml ∈ V, ml = ordAdd m (zfNat l) ∧
        ∀ p ∈ V, p ∈ f ↔ ∃ R ∈ borel V X ml, ∃ Φ ∈ V,
          p = ZFSet.pair R Φ ∧ apply ψ (ZFSet.pair r (ZFSet.pair m R)) = Φ := by
    have _ : aleph1In V ∈ V := aleph1In_mem; have _ := hω; have _ := hlV; have _ := hψ_m
    have hB_def := def_borel (V := V)
    have hadd := definable3_ordAdd (M := V)
    have hadd_eq : Definable3 V fun z α β ↦ z = ordAdd α β :=
      (hadd.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    have hB_mem : Definable2 V fun R ml ↦ R ∈ borel V X ml := by
      have h1 : Definable2 V fun R ml ↦ ∃ Bml ∈ V, Bml = borel V X ml ∧ R ∈ Bml := by
        zfdef [hB_def]
      exact h1.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, he, hR⟩ ↦ by rwa [he] at hR,
         fun hR ↦ ⟨borel V X (ρ 1), borel_mem _ hx _ (hρ 1), rfl, hR⟩⟩
    have h1 : Definable2 V fun rm f ↦
      ∃ r ∈ aleph1In V, ∃ m ∈ ZFSet.omega.{u}, rm = ZFSet.pair r m ∧
        ∃ ml ∈ V, ml = ordAdd m (zfNat l) ∧
        ∀ p ∈ V, p ∈ f ↔ ∃ R ∈ V, R ∈ borel V X ml ∧ ∃ Φ ∈ V,
          p = ZFSet.pair R Φ ∧ apply ψ (ZFSet.pair r (ZFSet.pair m R)) = Φ := by
      have hpair_mem : ∀ a ∈ V, ∀ b ∈ V, ZFSet.pair a b ∈ V := fun _ ha _ hb ↦ pair_mem ha hb
      zfdef [hadd_eq, hB_mem, def_app (V := V), app_mem (V := V), hpair_mem]
    exact h1.of_iff fun _ _ ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦
      exists_congr fun ml ↦ and_congr_right fun hmlV ↦
      and_congr_right fun _ ↦
      forall_congr' fun _ ↦ imp_congr_right fun _ ↦
      iff_congr Iff.rfl (exists_congr fun R ↦
        ⟨fun ⟨_, hR, h⟩ ↦ ⟨hR, h⟩,
         fun ⟨hR, h⟩ ↦ ⟨TransitiveModel.trans (borel_mem _ hx _ hmlV) hR, hR, h⟩⟩)
  let Φ_tab := ZFSet.pairSep (fun rm f ↦
      ∃ r ∈ aleph1In V, ∃ m ∈ ZFSet.omega.{u}, rm = ZFSet.pair r m ∧
        ∃ ml ∈ V, ml = ordAdd m (zfNat l) ∧
        ∀ p ∈ V, p ∈ f ↔ ∃ R ∈ borel V X ml, ∃ Φ ∈ V,
          p = ZFSet.pair R Φ ∧ apply ψ (ZFSet.pair r (ZFSet.pair m R)) = Φ)
    domTab fCod
  have hΦ_tab_m : Φ_tab ∈ V := pairSep_mem hΦ_tab_def hdomTab_m hfCod_m
  have hmk_f : ∀ r ∈ aleph1In V, ∀ m : ℕ, ∃ f ∈ fCod,
      ZFSet.IsFunc (borel V X (zfNat (m + l))) (borel V X (zfNat m)) f ∧
      (∀ p ∈ V, p ∈ f ↔ ∃ R ∈ borel V X (ordAdd (zfNat m) (zfNat l)), ∃ Φ ∈ V,
        p = ZFSet.pair R Φ ∧ apply ψ (ZFSet.pair r (ZFSet.pair (zfNat m) R)) = Φ) ∧
      ∀ R ∈ borel V X (zfNat (m + l)),
        apply f R = apply ψ (ZFSet.pair r (ZFSet.pair (zfNat m) R)) := by
    intro r hr m
    have hBml_m : borel V X (zfNat (m + l)) ∈ V := borel_mem _ hx _ (zfNat_mem_Vbt V (m + l))
    have hBm_m : borel V X (zfNat m) ∈ V := borel_mem _ hx _ (zfNat_mem_Vbt V m)
    have hdef_f : Definable2 V fun R Φ ↦
        apply ψ (ZFSet.pair r (ZFSet.pair (zfNat m) R)) = Φ := by
      have _ := hψ_m; have _ : r ∈ V := TransitiveModel.trans aleph1In_mem hr
      have _ : zfNat.{u} m ∈ V := zfNat_mem_Vbt V m
      zfdef [def_app (V := V), app_mem (V := V)]
    let f := ZFSet.pairSep (fun R Φ ↦
        apply ψ (ZFSet.pair r (ZFSet.pair (zfNat m) R)) = Φ)
      (borel V X (zfNat (m + l))) (borel V X (zfNat m))
    have hfm : f ∈ V := pairSep_mem hdef_f hBml_m hBm_m
    have hf_sub : f ⊆ ZFSet.prod qSet qSet := fun p hp ↦ by
      obtain ⟨R, hR, Φ, hΦ, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨borel_mem_qSet hx hR, borel_mem_qSet hx hΦ⟩
    have hf_fcod : f ∈ fCod := (mem_powersetIn (prod_mem hqSet_m hqSet_m)).mpr ⟨hfm, hf_sub⟩
    have hf_func : ZFSet.IsFunc (borel V X (zfNat (m + l))) (borel V X (zfNat m)) f :=
      ⟨Filling.pairSep_subset, fun R hR ↦ by
        have hpin : ZFSet.pair r (ZFSet.pair (zfNat m) R) ∈ dAll :=
          ZFSet.pair_mem_prod.mpr ⟨hr, (mem_reqFamilyPool hx l).mpr ⟨m, R, hR, rfl⟩⟩
        obtain ⟨r', _, m', _, R', _, heq, hΦb, -⟩ := hψ_spec _ hpin
        obtain ⟨rfl, hmr⟩ := ZFSet.pair_inj.mp heq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hmr
        exact ⟨apply ψ (ZFSet.pair r (ZFSet.pair (zfNat m) R)),
          Filling.pair_mem_pairSep.mpr ⟨hR, hΦb, rfl⟩, fun Φ' hΦ' ↦
            (Filling.pair_mem_pairSep.mp hΦ').2.2.symm⟩⟩
    refine ⟨f, hf_fcod, hf_func, fun p _ ↦ by
      rw [ordAdd_zfNat]
      constructor
      · intro hp
        obtain ⟨R, hR, Φ, hΦ, rfl, he⟩ := ZFSet.mem_pairSep.mp hp
        exact ⟨R, hR, Φ, TransitiveModel.trans hBm_m hΦ, rfl, he⟩
      · rintro ⟨R, hR, Φ, _, rfl, rfl⟩
        have hpin : ZFSet.pair r (ZFSet.pair (zfNat m) R) ∈ dAll :=
          ZFSet.pair_mem_prod.mpr ⟨hr, (mem_reqFamilyPool hx l).mpr ⟨m, R, hR, rfl⟩⟩
        obtain ⟨r', _, m', _, R', _, heq, hΦb, -⟩ := hψ_spec _ hpin
        obtain ⟨rfl, hmr⟩ := ZFSet.pair_inj.mp heq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hmr
        exact Filling.pair_mem_pairSep.mpr ⟨hR, hΦb, rfl⟩,
      fun R hR ↦ by
        have hpin : ZFSet.pair r (ZFSet.pair (zfNat m) R) ∈ dAll :=
          ZFSet.pair_mem_prod.mpr ⟨hr, (mem_reqFamilyPool hx l).mpr ⟨m, R, hR, rfl⟩⟩
        obtain ⟨r', _, m', _, R', _, heq, hΦb, -⟩ := hψ_spec _ hpin
        obtain ⟨rfl, hmr⟩ := ZFSet.pair_inj.mp heq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hmr
        exact apply_eq_of_mem (isFunction_of_isFunc hf_func)
          (Filling.pair_mem_pairSep.mpr ⟨hR, hΦb, rfl⟩)⟩
  have hΦ_tab_f : ZFSet.IsFunc domTab fCod Φ_tab :=
    ⟨Filling.pairSep_subset, fun rm hrm ↦ by
      obtain ⟨r, hr, mv, hmv, rfl⟩ := ZFSet.mem_prod.mp hrm
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmv
      obtain ⟨f, hfc, _, hiff, -⟩ := hmk_f r hr m
      have hfm : f ∈ V := TransitiveModel.trans hfCod_m hfc
      refine ⟨f, Filling.pair_mem_pairSep.mpr ⟨hrm, hfc, r, hr, zfNat m, hmv, rfl,
        ordAdd (zfNat m) (zfNat l), ordAdd_mem (zfNat_mem_Vbt V m) hlV, rfl, hiff⟩,
        fun f' hf' ↦ ?_⟩
      obtain ⟨_, hf'c, r', _, m', _, heq, ml', _, rfl, hiff'⟩ := Filling.pair_mem_pairSep.mp hf'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      have hf'm : f' ∈ V := TransitiveModel.trans hfCod_m hf'c
      exact ZFSet.ext fun p ↦ by
        by_cases hp : p ∈ V
        · rw [hiff' p hp, hiff p hp]
        · exact ⟨fun h ↦ (hp (TransitiveModel.trans hf'm h)).elim,
            fun h ↦ (hp (TransitiveModel.trans hfm h)).elim⟩⟩
  have hrk : ∀ k : ℕ, (zfNat.{u} k).rank = k := fun k ↦ by
    induction k with
    | zero => simp [zfNat]
    | succ j ih =>
      change (insert (zfNat j) (zfNat j)).rank = j + 1
      simp [ZFSet.rank_insert, ih]
  have hΦ_tab_app : ∀ r ∈ aleph1In V, ∀ m : ℕ,
      ZFSet.IsFunc (borel V X (zfNat (m + l))) (borel V X (zfNat m))
        (apply Φ_tab (ZFSet.pair r (zfNat m))) ∧
      ∀ R ∈ borel V X (zfNat (m + l)),
        apply (apply Φ_tab (ZFSet.pair r (zfNat m))) R =
          apply ψ (ZFSet.pair r (ZFSet.pair (zfNat m) R)) := by
    intro r hr m
    obtain ⟨f, hfc, hf_func, hiff, happ⟩ := hmk_f r hr m
    have heq : apply Φ_tab (ZFSet.pair r (zfNat m)) = f :=
      apply_eq_of_mem (isFunction_of_isFunc hΦ_tab_f)
        (Filling.pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, zfNat_mem_omega m⟩, hfc,
          r, hr, zfNat m, zfNat_mem_omega m, rfl,
          ordAdd (zfNat m) (zfNat l), ordAdd_mem (zfNat_mem_Vbt V m) hlV, rfl, hiff⟩)
    rw [heq]; exact ⟨hf_func, happ⟩
  -- Wrap `(apply Φ_tab (r, -), apply 𝒞_tab r)` as a `BorelChoiceOp V X l B ∅` for each `r`.
  have hmk_op : ∀ r ∈ aleph1In V, ∃ op : BorelChoiceOp V X l B ∅,
      op.𝒞 = apply 𝒞_tab r ∧
      ∀ m : ℕ, op.Φ m = apply Φ_tab (ZFSet.pair r (zfNat m)) := by
    intro r hr
    obtain ⟨_, _, _, ⟨hsub, hfip⟩, -, -⟩ := h𝒞_app r hr
    have h𝒞m : apply 𝒞_tab r ∈ V :=
      TransitiveModel.trans hcCod_m (apply_mem_codomain h𝒞_tab_f hr)
    refine ⟨{
      Φ := fun m ↦ apply Φ_tab (ZFSet.pair r (zfNat m))
      Φ_mem := fun m ↦
        TransitiveModel.trans hfCod_m
          (apply_mem_codomain hΦ_tab_f (ZFSet.pair_mem_prod.mpr ⟨hr, zfNat_mem_omega m⟩))
      Φ_func := fun m ↦ (hΦ_tab_app r hr m).1
      𝒞 := apply 𝒞_tab r
      𝒞_mem := h𝒞m
      𝒞₀_sub := ZFSet.empty_subset _
      𝒞_sub_pool := hsub
      𝒞_has := fun m R hR ↦ by
        rw [(hΦ_tab_app r hr m).2 R hR]
        have hpin : ZFSet.pair r (ZFSet.pair (zfNat m) R) ∈ dAll :=
          ZFSet.pair_mem_prod.mpr ⟨hr, (mem_reqFamilyPool hx l).mpr ⟨m, R, hR, rfl⟩⟩
        obtain ⟨r', _, m', _, R', _, heq, -, S, _, ⟨m₁, _, R₁, _, Φ₁, _, hpe, hSeq⟩, hSin⟩ :=
          hψ_spec _ hpin
        obtain ⟨rfl, hmr⟩ := ZFSet.pair_inj.mp heq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hmr
        obtain ⟨hm1, hrp1⟩ := ZFSet.pair_inj.mp hpe
        obtain ⟨hr1, hφ1⟩ := ZFSet.pair_inj.mp hrp1
        subst hm1 hr1 hφ1
        rw [signedFiberZF_zfNat hx l m] at hSeq
        rwa [← hSeq]
      𝒞_fip := fun s hs ↦ by
        have h0t : (∅ : ZFSet.{u}) ∈ tuples V X (zfNat 0) :=
          (mem_tuples hx (zfNat_mem_omega 0)).mpr
            ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
             fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
        have hres := hfip.2 s hs ∅ h0t
        intro D hDm hDX hDc
        obtain ⟨z, hzt, hzd, hza, hzS⟩ := hres D hDm hDX hDc
        refine ⟨z, hzt, hzd, hza, ?_⟩
        obtain ⟨hzB, hzall⟩ := ZFSet.mem_sep.mp hzS
        refine ZFSet.mem_sep.mpr ⟨hzB, fun e he ↦ ?_⟩
        have hm := (ZFSet.mem_sep.mp hzall).2 e he
        have h0u : concatTuple 0 e.1 ∅ e.2.2 = e.2.2 := by
          have hcf : ZFSet.IsFunc (zfNat e.1) X (concatTuple 0 e.1 ∅ e.2.2) := by
            simpa [Nat.zero_add] using
              (mem_tuples hx (zfNat_mem_omega (0 + e.1))).mp
                (concatTuple_mem_tuples hx h0t (hs e he).2)
          refine func_ext hcf ((mem_tuples hx (zfNat_mem_omega e.1)).mp (hs e he).2)
            fun idx hidx ↦ ?_
          obtain ⟨q, rfl⟩ := index_cases hidx
          change apply (zfFinSeq (0 + e.1) fun w : Fin (0 + e.1) ↦
            if w.val < 0 then apply ∅ (zfNat w.val) else apply e.2.2 (zfNat (w.val - 0)))
            (zfNat q.val) = _
          have hq' : (⟨q.val, by omega⟩ : Fin (0 + e.1)).val = q.val := rfl
          rw [← hq', tuple_apply _ ⟨q.val, by omega⟩]; simp
        have hcz : concatTuple 0 l ∅ z = z := by
          have hcf : ZFSet.IsFunc (zfNat l) X (concatTuple 0 l ∅ z) := by
            simpa [Nat.zero_add] using
              (mem_tuples hx (zfNat_mem_omega (0 + l))).mp
                (concatTuple_mem_tuples hx h0t (hBsub hzB))
          refine func_ext hcf ((mem_tuples hx (zfNat_mem_omega l)).mp (hBsub hzB))
            fun idx hidx ↦ ?_
          obtain ⟨q, rfl⟩ := index_cases hidx
          change apply (zfFinSeq (0 + l) fun w : Fin (0 + l) ↦
            if w.val < 0 then apply ∅ (zfNat w.val) else apply z (zfNat (w.val - 0)))
            (zfNat q.val) = _
          have hq' : (⟨q.val, by omega⟩ : Fin (0 + l)).val = q.val := rfl
          rw [← hq', tuple_apply _ ⟨q.val, by omega⟩]; simp
        have htail : (zfFinSeq l fun i ↦ apply (concatTuple 0 l ∅ z) (zfNat (0 + i.val))) = z := by
          rw [hcz]
          exact func_ext (tuple_func fun i ↦
              apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega l)).mp (hBsub hzB))
                (by simp only [zero_add]; exact index_mem i))
            ((mem_tuples hx (zfNat_mem_omega l)).mp (hBsub hzB)) fun idx hidx ↦ by
              obtain ⟨q, rfl⟩ := index_cases hidx; rw [tuple_apply _ q]; simp
        rw [h0u, htail] at hm
        simpa [Nat.zero_add] using hm
    }, rfl, fun _ ↦ rfl⟩
  exact ⟨{
    𝒞_tab := 𝒞_tab
    𝒞_tab_mem := h𝒞_tab_m
    Φ_tab := Φ_tab
    Φ_tab_mem := hΦ_tab_m
    Φ_func := fun r hr m ↦ (hΦ_tab_app r hr m).1
    padRight_disagree_nonpos := fun r hr {n k R₁ R₂} hR₁ hR₂ hagree ↦ by
      obtain ⟨op, -, hopΦ⟩ := hmk_op r hr
      simpa [hopΦ] using op.padRight_disagree_nonpos hx hR₁ hR₂ hagree
    disagree_nonpos := fun r hr {N m₁ m₂} σ₁ σ₂ {R₁ R₂ U} hR₁ hR₂ hU hagree ↦ by
      obtain ⟨op, -, hopΦ⟩ := hmk_op r hr
      simpa [hopΦ] using op.disagree_nonpos (hx := hx) σ₁ σ₂ hR₁ hR₂ hU hagree
    ultra_zero := fun r hr ↦ by
      obtain ⟨op, -, hopΦ⟩ := hmk_op r hr
      simpa [hopΦ] using op.ultra_zero (hx := hx) hB
    pos_of_mem_Φ := fun r hr {m R u} hR hu hmem ↦ by
      obtain ⟨op, -, hopΦ⟩ := hmk_op r hr
      rw [← hopΦ] at hmem
      have hfp := op.𝒞_fip [⟨m, signedFiber V X m l R (apply (op.Φ m) R), u⟩] fun e he ↦ by
        simp only [List.mem_cons, List.mem_nil_iff, or_false] at he
        subst he; exact ⟨op.𝒞_has m R hR, hu⟩
      refine positive_mono hfp fun z hz ↦ ?_
      obtain ⟨hzB, hall⟩ := ZFSet.mem_sep.mp hz
      have hm := hall ⟨m, signedFiber V X m l R (apply (op.Φ m) R), u⟩ (by simp)
      dsimp only at hm
      rw [mem_signedFiber_concat hx hu (hBsub hzB)] at hm
      exact ZFSet.mem_sep.mpr ⟨hzB, hm.mp hmem⟩
    top_mem_Φ := fun r hr {m R u} hR hu hcov ↦ by
      obtain ⟨op, -, hopΦ⟩ := hmk_op r hr
      rw [← hopΦ]; by_contra hno
      have hfp := op.𝒞_fip [⟨m, signedFiber V X m l R (apply (op.Φ m) R), u⟩] fun e he ↦ by
        simp only [List.mem_cons, List.mem_nil_iff, or_false] at he
        subst he; exact ⟨op.𝒞_has m R hR, hu⟩
      obtain ⟨z, _, _, _, hz⟩ := hfp ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
      obtain ⟨hzB, hall⟩ := ZFSet.mem_sep.mp hz
      have hm := hall ⟨m, signedFiber V X m l R (apply (op.Φ m) R), u⟩ (by simp)
      dsimp only at hm
      rw [mem_signedFiber_concat hx hu (hBsub hzB)] at hm
      exact hno (hm.mpr (hcov z hzB))
    inter_mem_Φ := fun r hr {m R₁ R₂ R₃ u} hR₁ hR₂ hR₃ hu hm₁ hm₂ hsub ↦ by
      obtain ⟨op, -, hopΦ⟩ := hmk_op r hr
      rw [← hopΦ] at hm₁ hm₂ ⊢; by_contra hno
      have hfp := op.𝒞_fip
        [⟨m, signedFiber V X m l R₁ (apply (op.Φ m) R₁), u⟩,
         ⟨m, signedFiber V X m l R₂ (apply (op.Φ m) R₂), u⟩,
         ⟨m, signedFiber V X m l R₃ (apply (op.Φ m) R₃), u⟩] fun e he ↦ by
          simp only [List.mem_cons, List.mem_nil_iff, or_false] at he
          rcases he with rfl | rfl | rfl
          · exact ⟨op.𝒞_has m R₁ hR₁, hu⟩
          · exact ⟨op.𝒞_has m R₂ hR₂, hu⟩
          · exact ⟨op.𝒞_has m R₃ hR₃, hu⟩
      obtain ⟨z, _, _, _, hz⟩ := hfp ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
      obtain ⟨hzB, hall⟩ := ZFSet.mem_sep.mp hz
      have h1 := hall ⟨m, signedFiber V X m l R₁ (apply (op.Φ m) R₁), u⟩ (by simp)
      have h2 := hall ⟨m, signedFiber V X m l R₂ (apply (op.Φ m) R₂), u⟩ (by simp)
      have h3 := hall ⟨m, signedFiber V X m l R₃ (apply (op.Φ m) R₃), u⟩ (by simp)
      dsimp only at h1 h2 h3
      rw [mem_signedFiber_concat hx hu (hBsub hzB)] at h1 h2 h3
      exact hno (h3.mpr (hsub z hzB ⟨h1.mp hm₁, h2.mp hm₂⟩))
    decide_mem_Φ := fun r hr {m R₁ R₂ u} hR₁ hR₂ hu hcov ↦ by
      obtain ⟨op, -, hopΦ⟩ := hmk_op r hr
      rw [← hopΦ]; by_contra hno; push Not at hno
      have hfp := op.𝒞_fip
        [⟨m, signedFiber V X m l R₁ (apply (op.Φ m) R₁), u⟩,
         ⟨m, signedFiber V X m l R₂ (apply (op.Φ m) R₂), u⟩] fun e he ↦ by
          simp only [List.mem_cons, List.mem_nil_iff, or_false] at he
          rcases he with rfl | rfl
          · exact ⟨op.𝒞_has m R₁ hR₁, hu⟩
          · exact ⟨op.𝒞_has m R₂ hR₂, hu⟩
      obtain ⟨z, _, _, _, hz⟩ := hfp ∅ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
      obtain ⟨hzB, hall⟩ := ZFSet.mem_sep.mp hz
      have h1 := hall ⟨m, signedFiber V X m l R₁ (apply (op.Φ m) R₁), u⟩ (by simp)
      have h2 := hall ⟨m, signedFiber V X m l R₂ (apply (op.Φ m) R₂), u⟩ (by simp)
      dsimp only at h1 h2
      rw [mem_signedFiber_concat hx hu (hBsub hzB)] at h1 h2
      exact (hcov z hzB).elim (fun hc ↦ hno.1 (h1.mpr hc)) (fun hc ↦ hno.2 (h2.mpr hc))
    covers_seed := fun m R hR hRpos ↦ by
      obtain ⟨r, hr, her⟩ := he_surj _ ((mem_seedPool hx hBsub).mpr ⟨m, R, hR, rfl, hRpos⟩)
      obtain ⟨S₀, -, -, -, -, mv, hmv, R', _, her', hS₀, hcov'⟩ := h𝒞_app r hr
      obtain ⟨hm_eq, hR_eq⟩ := ZFSet.pair_inj.mp (her'.symm.trans her)
      obtain ⟨m', rfl⟩ := mem_omega_iff.mp hmv
      have hm' : m' = m := zfNat_injective hm_eq
      subst hm' hR_eq
      have hpin : ZFSet.pair r (ZFSet.pair (zfNat m') R') ∈ dAll :=
        ZFSet.pair_mem_prod.mpr ⟨hr, (mem_reqFamilyPool hx l).mpr ⟨m', R', hR, rfl⟩⟩
      obtain ⟨r', _, m₀, _, R'', _, heq, hΦb, S, hSm, hSeq, hSin⟩ := hψ_spec _ hpin
      obtain ⟨rfl, hmr⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hmr
      obtain ⟨D, hDm, hDiff, hnot⟩ :=
        hcov' _ (TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbt V m')) hΦb)
          hΦb S hSm hSeq hSin
      have hDeq : D = ZFSet.sep (fun u ↦
          u ∉ apply (apply Φ_tab (ZFSet.pair r (zfNat m'))) R') S₀ := by
        rw [(hΦ_tab_app r hr m').2 R' hR]
        refine ZFSet.ext fun u ↦ ?_
        have hS₀m := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vbt V m')) hS₀.1
        by_cases hu : u ∈ V
        · rw [hDiff u hu, ZFSet.mem_sep]
        · exact ⟨fun h ↦ (hu (TransitiveModel.trans hDm h)).elim,
            fun h ↦ (hu (TransitiveModel.trans hS₀m (ZFSet.mem_sep.mp h).1)).elim⟩
      exact ⟨r, hr, S₀, mem_positives.mpr hS₀, hDeq ▸ hnot⟩
  }⟩

end TopologyByExample.Forcing.CaptureWideModels

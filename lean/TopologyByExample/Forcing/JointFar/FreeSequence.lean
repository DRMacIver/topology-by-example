/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointFar.Fusion
public import TopologyByExample.Forcing.JointFar.Wide
public import TopologyByExample.Forcing.SequentialModels.FreeTransfer
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.FarRelationRows.FreeSequence
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Proper.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Free sequences given by a generic filter for the joint poset

Let `G` be a generic filter for the poset which belongs to a directed set `E` of relations of being
far, and let `R` be in `E`. Some condition in `G` has a mark `(R, t)` where `t` is its set of
ultrafilters. So each condition in `G` with this mark gives a set which belongs to all its
ultrafilters outside `t` and which is far from a set almost containing the set of the decreasing
sequence given by the condition. As for one relation we choose conditions `p_ξ` in `G` with this
mark and ultrafilters `z_ξ` outside `t` such that `z_ξ` belongs to `p_η` if and only if `ξ < η`.
The pairs of far sets form a free sequence of length `ω₁` for `R`.

* `Tame.exists_extend`: a condition has a stronger one with a new late ultrafilter.
* `Tame.hasFreeSequenceOver`: the free sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E Z k B : ZFSet.{u}}
variable {R p t z α β ξ : ZFSet.{u}}

private theorem exists_common (hα : α ∈ aleph1In V) (hβ : β ∈ aleph1In V) :
    ∃ γ ∈ aleph1In V, α ⊆ γ ∧ β ⊆ γ := by
  have ho := isOrdinal_aleph1In (M := V)
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hα) (ho.mem hβ) with h | rfl | h
  · exact ⟨β, hβ, (ho.mem hβ).isTransitive _ h, fun _ h ↦ h⟩
  · exact ⟨α, hα, fun _ h ↦ h, fun _ h ↦ h⟩
  · exact ⟨α, hα, fun _ h ↦ h, (ho.mem hα).isTransitive _ h⟩

namespace Tame

variable (T : Tame V E Z k B)

include T

/-! ### The ultrafilters of the list -/

/-- The ultrafilters of the list belong to the set of ultrafilters. -/
theorem exists_eq (hξ : ξ ∈ aleph1In V) :
    ∃ z ∈ Z, ∀ F ∈ reals V, F ∈ z ↔ In k ξ F := by
  have h1 := aleph1In_mem (M := V)
  have hξV := trans h1 hξ
  have hs := singleton_mem hξV
  obtain ⟨R, hR⟩ := T.rels_nonempty
  have S := T.setting R hR
  obtain ⟨z, hz, h⟩ := T.exists_limit {{ξ}} (singleton_mem hs) (isCountableIn_singleton hs)
    ⟨_, ZFSet.mem_singleton.mpr rfl⟩ _ (isLimitOrdinal_aleph1In.2.2 ξ hξ) (fun Y hY ↦ by
      obtain rfl := ZFSet.mem_singleton.mp hY
      exact ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ ZFSet.mem_insert _ _, ξ,
        ZFSet.mem_singleton.mpr rfl⟩) fun Y hY Y' hY' ↦ by
      obtain rfl := ZFSet.mem_singleton.mp hY
      obtain rfl := ZFSet.mem_singleton.mp hY'
      exact ⟨_, ZFSet.mem_singleton.mpr rfl, fun _ h ↦ h, fun _ h ↦ h⟩
  have hl {F} (hF : F ∈ z) : In k ξ F := by
    obtain ⟨η, hη, h⟩ := h F hF _ (ZFSet.mem_singleton.mpr rfl)
    exact ZFSet.mem_singleton.mp hη ▸ h
  refine ⟨z, hz, fun F hF ↦ ⟨hl, fun hi ↦ (T.ults_ultra z hz F hF).resolve_right fun hc ↦ ?_⟩⟩
  obtain ⟨n, hn, -⟩ := (S.infinite (S.inter hi (hl hc))).2 _ ZFSet.omega_zero
  obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hn
  exact (mem_co.mp h2).2 h1

/-- Each ultrafilter of the list contains a set far from a set which almost contains a member of
the sequence. -/
theorem exists_apart_in (hR : R ∈ E) (hξ : ξ ∈ aleph1In V) : ∃ W ∈ reals V, In k ξ W ∧
    ∃ b ∈ reals V, Far R W b ∧ ∃ γ ∈ aleph1In V, AlmostSubset (apply B γ) b := by
  obtain ⟨z, hz, h⟩ := T.exists_eq hξ
  obtain ⟨W, hW, b, hb, hWb, h'⟩ := T.exists_apart R hR z hz
  have hWr := T.ults_sub z hz hW
  exact ⟨W, hWr, (h W hWr).mp hW, b, hb, hWb, h'⟩

/-- Each ultrafilter of the list misses a member of the sequence. -/
theorem exists_not_in (hξ : ξ ∈ aleph1In V) : ∃ γ ∈ aleph1In V, ¬ In k ξ (apply B γ) := by
  obtain ⟨R, hR⟩ := T.rels_nonempty
  obtain ⟨W, hW, hi, b, hb, hWb, γ, hγ, h⟩ := T.exists_apart_in hR hξ
  exact ⟨γ, hγ, (T.setting R hR).not_in_of_far hW hb hWb hi h⟩

/-- A countable set of ultrafilters of the list misses a member of the sequence. -/
theorem exists_all_not_in (htV : t ∈ V) (ht : t ⊆ aleph1In V) (hc : IsCountableIn V t) :
    ∃ γ ∈ aleph1In V, ∀ δ ∈ aleph1In V, γ ⊆ δ → ∀ ξ ∈ t, ¬ In k ξ (apply B δ) := by
  have hO := isOrdinal_aleph1In (M := V)
  obtain ⟨γ, hγ, h⟩ := exists_countable_bound (N := V)
    (R := fun ξ γ ↦ ¬ ZFSet.pair ξ (apply B γ) ∈ k) htV hc
    (.not (.mem' (.pair (.var 0) (defTerm_apply T.seq_mem (.var 1))) (.const T.list_mem)))
    fun ξ hξ ↦ T.exists_not_in (ht hξ)
  refine ⟨γ, hγ, fun δ hδ hγδ ξ hξ hi ↦ ?_⟩
  obtain ⟨ζ, hζ, h⟩ := h ξ hξ
  have hζ1 := hO.isTransitive.mem_trans hζ hγ
  exact h (T.up hi (T.seq_reals hζ1) (T.seq_le hδ (fun _ h ↦ hγδ
    ((hO.mem hγ).isTransitive _ hζ h)) hζ1))

/-! ### Extending conditions -/

/-- **Extending conditions.** Each condition has a stronger one of height at least `β` with an
ultrafilter which contains the set with number `β`. -/
theorem exists_extend (hp : p ∈ jconds V E Z k B) (hβ : β ∈ aleph1In V) :
    ∃ q ∈ jconds V E Z k B, JLe k B q p ∧ β ⊆ ht q ∧ ∃ y ∈ sup q, In k y (apply B β) := by
  have h1 := aleph1In_mem (M := V)
  have hO := isOrdinal_aleph1In (M := V)
  have hP := reals_mem (V := V)
  have hkV := T.list_mem
  have hB := T.seq_mem
  obtain ⟨-, h3, -, -, hMa⟩ := mem_jconds hp
  obtain ⟨h5, h6, h7⟩ := JointSetting.mem_supps hp
  obtain ⟨hM1, hM2, hM3⟩ := T.mem_mar hp
  obtain ⟨h8, h9, h10⟩ := T.mem_prm hp
  obtain ⟨R₀, hR₀⟩ := T.rels_nonempty
  have S₀ := T.setting R₀ hR₀
  -- a common bound for the promises
  have hd : Definable2 V fun g γ ↦ ∀ ξ ∈ aleph1In V, ZFSet.pair ξ (apply B γ) ∈ k →
      ∀ γ' ∈ aleph1In V, ∃ α ∈ aleph1In V, ∃ W ∈ reals V, ZFSet.pair α W ∈ snd g ∧
        ZFSet.pair ξ W ∈ k ∧ γ' ∈ α :=
    .ball' (.const h1) (.imp (.mem' (.pair (.var 0) (defTerm_apply hB (.var 2))) (.const hkV))
      (.ball' (.const h1) (.bex' (.const h1) (.bex' (.const hP) (.and
        (.mem' (.pair (.var 1) (.var 0)) (defTerm_snd (.var 4))) (.and
          (.mem' (.pair (.var 3) (.var 0)) (.const hkV)) (.mem' (.var 2) (.var 1))))))))
  obtain ⟨α, hα, hαb⟩ := exists_countable_bound h8 h10 hd fun g hg ↦ by
    obtain ⟨R, f, rfl, hR, hf, -, hfp⟩ := exists_of_mem_jproms (h9 hg)
    obtain ⟨γ, hγ, h⟩ := T.exists_bound R hR f hf hfp
    refine ⟨γ, hγ, fun ξ hξ hi γ' hγ' ↦ ?_⟩
    obtain ⟨z, hz, hzi⟩ := T.exists_eq hξ
    obtain ⟨α, hα, W, hW, h2, ⟨F, hF, hFz, hFW⟩, h3⟩ :=
      h z hz ((hzi _ (T.seq_reals hγ)).mpr hi) γ' hγ'
    rw [snd_pair]
    exact ⟨α, hα, W, hW, h2, (T.setting R hR).in_of_inside hW ⟨F, hF, (hzi F hF).mp hFz, hFW⟩, h3⟩
  obtain ⟨γ₀, hγ₀, hγs⟩ := T.exists_all_not_in h5 h6 h7
  obtain ⟨β₁, hβ₁, hαβ, hpβ⟩ := exists_common hα h3
  obtain ⟨β₂, hβ₂, h12, hββ⟩ := exists_common hβ₁ hβ
  obtain ⟨β₃, hβ₃, h23, hγ3⟩ := exists_common hβ₂ hγ₀
  obtain ⟨y, hy, hyB⟩ := S₀.exists_in (S₀.seq_reals hβ₃) (S₀.seq_infinite hβ₃)
  have hyl {γ} (hγ : γ ∈ aleph1In V) (h : γ ⊆ β₃) : In k y (apply B γ) :=
    T.up hyB (T.seq_reals hγ) (T.seq_le hβ₃ h hγ)
  have hyp : In k y (apply B (ht p)) := hyl h3 fun _ h ↦ h23 (h12 (hpβ h))
  have hyn : y ∉ sup p := fun h ↦ hγs β₃ hβ₃ hγ3 y h hyB
  have hyV := trans h1 hy
  have hsV := insert_mem hyV h5
  -- a common bound for the marks
  obtain ⟨δ, hδ, hδm⟩ := exists_countable_bound (N := V) (R := fun m γ ↦ ∃ W ∈ reals V,
      ∃ b ∈ reals V, ZFSet.pair W b ∈ fst m ∧ ZFSet.pair y W ∈ k ∧ AlmostSubset (apply B γ) b)
    hM1 hM3 (.bex' (.const hP) (.bex' (.const hP) (.and
      (.mem' (.pair (.var 1) (.var 0)) (defTerm_fst (.var 2))) (.and
        (.mem' (.pair (.const hyV) (.var 1)) (.const hkV))
          (definable2_almostSubset.app (defTerm_apply hB (.var 3)) (.var 0)))))) fun m hm ↦ by
      obtain ⟨R, hR, t, -, z, -, rfl⟩ := exists_of_mem_marks (hM2 hm)
      obtain ⟨W, hW, hi, b, hb, hWb, γ, hγ, h⟩ := T.exists_apart_in hR hy
      exact ⟨γ, hγ, W, hW, b, hb, by rwa [fst_pair], hi, h⟩
  obtain ⟨β₄, hβ₄, h34, hδ4⟩ := exists_common hβ₃ hδ
  have hp4 : ht p ⊆ β₄ := fun _ h ↦ h34 (h23 (h12 (hpβ h)))
  -- the restricted promises
  have hres : Definable2 V fun g x ↦ x = ZFSet.pair (fst g)
      (restr k (snd g) (insert y (sup p)) (sup p)) := by
    have h : Definable2 V fun g x ↦ ∃ r ∈ V, r = restr k (snd g) (insert y (sup p)) (sup p) ∧
        x = ZFSet.pair (fst g) r :=
      .ex' (.and (definable_restr hkV (.var 0) (defTerm_snd (.var 1)) (.const hsV) (.const h5))
        (.eq' (.var 2) (.pair (defTerm_fst (.var 1)) (.var 0))))
    refine h.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦
      ⟨_, restr_mem hkV (snd_mem (hρ 0)) hsV h5, rfl, h⟩⟩
    rintro ⟨_, -, rfl, h⟩
    exact h
  have hrV {g} (hg : g ∈ V) : ZFSet.pair (fst g)
      (restr k (snd g) (insert y (sup p)) (sup p)) ∈ V :=
    pair_mem (fst_mem hg) (restr_mem hkV (snd_mem hg) hsV h5)
  obtain ⟨Φ, hΦ, hΦc, hΦm⟩ := NoNewReals.exists_countable_image hres h8 h10 fun g hg ↦
    ⟨_, ⟨hrV (trans h8 hg), rfl⟩, fun _ h ↦ h.2⟩
  have hΦp : Φ ⊆ jproms V E k B := fun g' hg' ↦ by
    obtain ⟨-, g, hg, rfl⟩ := (hΦm g').mp hg'
    obtain ⟨R, f, rfl, hR, hfV, hfs, hfp⟩ := exists_of_mem_jproms (h9 hg)
    rw [fst_pair, snd_pair]
    refine mem_jproms.mpr ⟨hR, restr_mem hkV hfV hsV h5, fun _ h ↦ hfs (restr_subset h),
      hfp.mono restr_subset fun γ hγ ↦ ?_⟩
    obtain ⟨γ', hγ', h⟩ := hαb _ hg
    have hγ1 := hO.isTransitive.mem_trans hγ' hα
    obtain ⟨a, ha, W, hW, haW, hyW, hγa⟩ := h y hy (hyl hγ1 fun _ h ↦
      h23 (h12 (hαβ ((hO.mem hα).isTransitive _ hγ' h)))) γ hγ
    rw [snd_pair] at haW
    refine ⟨a, ha, W, hW, pair_mem_restr.mpr ⟨haW, fun ξ hξ hξp ↦ ?_⟩, trivial, hγa⟩
    rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
    exacts [hyW, (hξp hξ).elim]
  refine ⟨jcond V k B (insert y (sup p)) β₄ (mar p) Φ, jcond_mem.mpr ⟨(mem_ctbl h1).mpr
    ⟨hsV, fun ξ hξ ↦ ?_, isCountableIn_insert hyV h5 h7⟩, hβ₄, (mem_jconds hp).2.2.1,
      (mem_ctbl T.jproms_mem).mpr ⟨hΦ, hΦp, hΦc⟩, fun m hm ↦ ?_⟩, ⟨?_, ?_, fun ξ hξ hn ↦ ?_, ?_,
        fun g hg ↦ ?_⟩, ?_, y, ?_, hyl hβ fun _ h ↦ h23 (hββ h)⟩
  · rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
    exacts [hy, h6 hξ]
  · obtain ⟨W, hW, b, hb, hWb, hWp, hBb⟩ := hMa m hm
    obtain ⟨γ, hγ, W', hW', b', hb', hWb', hyW, hγb⟩ := hδm m hm
    obtain ⟨R, hR, t, -, z, -, rfl⟩ := exists_of_mem_marks (hM2 hm)
    rw [fst_pair] at hWb hWb' ⊢
    rw [snd_pair, fst_pair] at hWp ⊢
    have S := T.setting R hR
    have hbb := inter_reals hb hb'
    have hWW := union_reals hW hW'
    have hs := sub_omega (T.seq_reals hβ₄)
    have hγ1 := hO.isTransitive.mem_trans hγ hδ
    have hγ4 : γ ⊆ β₄ := fun _ h ↦ hδ4 ((hO.mem hδ).isTransitive _ hγ h)
    refine ⟨W ∪ W', hWW, b ∩ b', hbb, S.union hW hW' hbb (S.mono_right hW hbb hb
      (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hWb) (S.mono_right hW' hbb hb'
        (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hWb'), fun ξ hξ hn ↦ ?_,
          ((T.seq_le hβ₄ hp4 h3).trans hBb hs).inter ((T.seq_le hβ₄ hγ4 hγ1).trans hγb hs) hs⟩
    rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
    · exact T.up hyW hWW (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
    · exact T.up (hWp ξ hξ hn) hWW (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  · rw [sup_jcond]
    exact fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  · rwa [ht_jcond]
  · rw [sup_jcond] at hξ
    rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
    exacts [hyp, (hn hξ).elim]
  · rw [mar_jcond]
  · rw [sup_jcond, prm_jcond]
    exact (hΦm _).mpr ⟨hrV (trans h8 hg), g, hg, rfl⟩
  · rw [ht_jcond]
    exact fun _ h ↦ h34 (h23 (hββ h))
  · rw [sup_jcond]
    exact ZFSet.mem_insert _ _

/-- Each condition has a stronger one with a mark for a given relation which lists the
ultrafilters of the condition. -/
theorem exists_mark (hR : R ∈ E) (hp : p ∈ jconds V E Z k B) :
    ∃ q ∈ jconds V E Z k B, JLe k B q p ∧
      ∃ z ∈ Z, ZFSet.pair R (ZFSet.pair (sup q) z) ∈ mar q := by
  have S := T.setting R hR
  obtain ⟨z, hz⟩ := T.ults_nonempty
  obtain ⟨h1, h2, -⟩ := mem_jconds hp
  have hm : ZFSet.pair R (ZFSet.pair (sup p) z) ∈ marks V E Z :=
    ZFSet.pair_mem_prod.mpr ⟨hR, ZFSet.pair_mem_prod.mpr ⟨h1, hz⟩⟩
  have hmV := trans T.marks_mem hm
  obtain ⟨hq, hqp⟩ := T.extend hp h2 (fun _ h ↦ h)
    (M := {ZFSet.pair R (ZFSet.pair (sup p) z)}) (Φ := ∅) ((mem_ctbl T.marks_mem).mpr
      ⟨singleton_mem hmV, fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hm,
        isCountableIn_singleton hmV⟩) ((mem_ctbl T.jproms_mem).mpr
          ⟨empty_mem V, ZFSet.empty_subset _, empty_countable⟩) fun m hm ↦ by
      obtain rfl := ZFSet.mem_singleton.mp hm
      rw [fst_pair, snd_pair, fst_pair]
      exact ⟨∅, mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩, _, omega_reals, S.far_empty,
        fun ξ hξ hn ↦ (hn hξ).elim, .of_subset (sub_omega (T.seq_reals h2))⟩
  refine ⟨_, hq, hqp, z, hz, ?_⟩
  rw [sup_jcond, mar_jcond]
  exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))

end Tame

/-! ### The sequence -/

/-- **The free sequence.** If the joint poset preserves `ω₁`, then each relation of the set has a
free sequence in the extension. -/
theorem Tame.hasFreeSequenceOver {N : CTM.{u}} (T : Tame N.carrier E Z k B)
    (hR₀ : R ∈ E) {G : Set ZFSet.{u}} (hG : IsGeneric T.poset G)
    (hω : aleph1In (N.extend _ hG).carrier = aleph1In N.carrier) :
    HasFreeSequenceOver N.carrier (N.extend _ hG).carrier R := by
  have S := T.setting R hR₀
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := hsub (aleph1In_mem (M := N.carrier))
  have hO := isOrdinal_aleph1In (M := N.carrier)
  have hr := hsub (reals_mem (V := N.carrier))
  have hB := hsub S.seq_mem
  have hR := hsub S.rel_mem
  have hk := hsub S.filt_mem
  have hgL : genericSet T.poset G ∈ (N.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hgm {x} : x ∈ genericSet T.poset G ↔ x ∈ G := mem_genericSet hG.subset
  set g := genericSet T.poset G
  have hc {p} (hp : p ∈ G) : p ∈ jconds N.carrier E Z k B := hG.subset hp
  have hht {p} (hp : p ∈ G) : ht p ∈ aleph1In N.carrier := (mem_jconds (hc hp)).2.1
  have hsup {p ξ} (hp : p ∈ G) (h : ξ ∈ sup p) : ξ ∈ aleph1In N.carrier :=
    ((mem_ctbl aleph1In_mem).mp (mem_jconds (hc hp)).1).2.1 h
  -- a condition with a mark
  obtain ⟨p₀, hp₀, ⟨z₀, hz₀, hm₀⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ ∃ z ∈ Z, ZFSet.pair R (ZFSet.pair (sup q) z) ∈ mar q)
    (.bex' (.const T.ults_mem) (.mem' (.pair (.const S.rel_mem) (.pair (defTerm_sup (.var 1))
      (.var 0))) (defTerm_mar (.var 1)))) fun p hp _ ↦ by
      obtain ⟨q, hq, hqp, h⟩ := T.exists_mark hR₀ hp
      exact ⟨q, hq, T.le_iff.mpr ⟨hq, hp, hqp⟩, h⟩
  set t := sup p₀
  obtain ⟨htV, hts, htc⟩ := JointSetting.mem_supps (hc hp₀)
  obtain ⟨γ₀, hγ₀, hγt⟩ := T.exists_all_not_in htV hts htc
  let m := ZFSet.pair R (ZFSet.pair t z₀)
  have hmV : m ∈ N.carrier := pair_mem S.rel_mem (pair_mem htV (trans T.ults_mem hz₀))
  -- conditions of the generic filter with late ultrafilters
  have hdense {β} (hβ : β ∈ aleph1In N.carrier) :
      ∃ q ∈ G, m ∈ mar q ∧ β ⊆ ht q ∧ ∃ y ∈ sup q, In k y (apply B β) := by
    have hd : Definable1 N.carrier fun q ↦ m ∈ mar q ∧ (∀ x ∈ β, x ∈ ht q) ∧
        ∃ y ∈ sup q, ZFSet.pair y (apply B β) ∈ k :=
      .and (.mem' (.const hmV) (defTerm_mar (.var 0))) (.and
        (.ball' (.const (trans aleph1In_mem hβ)) (.mem' (.var 0) (defTerm_ht (.var 1))))
        (.bex' (defTerm_sup (.var 0)) (.mem' (.pair (.var 0) (.const (apply_mem S.seq_mem
          (trans aleph1In_mem hβ)))) (.const S.filt_mem))))
    obtain ⟨q, hq, ⟨h2, h3, h4⟩, -⟩ := hG.meets_definable_denseBelow hp₀ hd fun p hp hpp ↦ by
      obtain ⟨q, hq, hqp, h2, h3⟩ := T.exists_extend hp hβ
      exact ⟨q, hq, T.le_iff.mpr ⟨hq, hp, hqp⟩, hqp.2.2.2.1 ((T.le_iff.mp hpp).2.2.2.2.2.1 hm₀),
        fun _ h ↦ h2 h, h3⟩
    exact ⟨q, hq, h2, fun _ h ↦ h3 _ h, h4⟩
  -- an ultrafilter of the generic filter belongs to `p` or contains its set
  have hdich {p q y} (hp : p ∈ G) (hq : q ∈ G) (hy : y ∈ sup q) :
      y ∈ sup p ∨ In k y (apply B (ht p)) := by
    obtain ⟨r, -, hrp, hrq⟩ := hG.directed hp hq
    by_cases h : y ∈ sup p
    · exact .inl h
    · exact .inr ((T.le_iff.mp hrp).2.2.2.2.1 y ((T.le_iff.mp hrq).2.2.1 hy) h)
  -- the recursion
  let Y := ZFSet.prod (jconds N.carrier E Z k B) (aleph1In N.carrier)
  have hY : Y ∈ (N.extend _ hG).carrier := prod_mem (hsub T.jconds_mem) h1
  let St (α r y : ZFSet.{u}) : Prop := (fst y ∈ g ∧ (∃ q ∈ g, snd y ∈ sup q) ∧
    (m ∈ mar (fst y) ∧ snd y ∉ t) ∧ ZFSet.pair (snd y) (apply B (ht (fst y))) ∈ k) ∧
    ∀ v ∈ α, ∀ z ∈ Y, ZFSet.pair v z ∈ r →
      snd z ∈ sup (fst y) ∧ ZFSet.pair (snd y) (apply B (ht (fst z))) ∈ k
  have hSt : Definable3 (N.extend _ hG).carrier St := by
    have ha {n} : DefTerm (N.extend _ hG).carrier fun ρ : ℕ → ZFSet.{u} ↦
        apply B (ht (fst (ρ n))) := defTerm_apply hB (defTerm_ht (defTerm_fst (.var n)))
    exact .and (.and (.mem' (defTerm_fst (.var 2)) (.const hgL)) (.and
      (.bex' (.const hgL) (.mem' (defTerm_snd (.var 3)) (defTerm_sup (.var 0)))) (.and (.and
        (.mem' (.const (hsub hmV)) (defTerm_mar (defTerm_fst (.var 2))))
        (.not (.mem' (defTerm_snd (.var 2)) (.const (hsub htV)))))
      (.mem' (.pair (defTerm_snd (.var 2)) ha) (.const hk)))))
      (.ball' (.var 0) (.ball' (.const hY) (.imp (.mem' (.pair (.var 1) (.var 0)) (.var 3))
        (.and (.mem' (defTerm_snd (.var 0)) (defTerm_sup (defTerm_fst (.var 4))))
          (.mem' (.pair (defTerm_snd (.var 4)) ha) (.const hk))))))
  have hz₀ : ZFSet.pair (jcond N.carrier k B ∅ ∅ ∅ ∅) ∅ ∈ Y :=
    ZFSet.pair_mem_prod.mpr ⟨T.one_mem, Setting.zero_mem⟩
  obtain ⟨f, hf, hstep⟩ := exists_ord_seq_of_step h1 hO hY hz₀ hSt fun α hα r hrL hrf hprev ↦ by
    have hrF := isFunction_of_isFunc hrf
    have hαc : IsCountableIn (N.extend _ hG).carrier α := isCountableIn_of_mem_aleph1In (hω ▸ hα)
    have hv {v} (hv : v ∈ α) := (hprev v hv).1
    have hsnd {v} (h : v ∈ α) : snd (apply r v) ∈ aleph1In N.carrier :=
      let ⟨q, hq, h⟩ := (hv h).2.1
      hsup (hgm.mp hq) h
    obtain ⟨β, hβ, hβb⟩ := exists_countable_bound (N := (N.extend _ hG).carrier)
      (R := fun v γ ↦ ¬ ZFSet.pair (snd (apply r v)) (apply B γ) ∈ k) (trans h1 hα) hαc
      (.not (.mem' (.pair (defTerm_snd (defTerm_apply hrL (.var 0))) (defTerm_apply hB (.var 1)))
        (.const hk))) fun v h ↦ by
          obtain ⟨γ, hγ, h⟩ := T.exists_not_in (hsnd h)
          exact ⟨γ, hω.symm ▸ hγ, h⟩
    rw [hω] at hβ
    obtain ⟨p, hp, hmp, hβp, -⟩ := hdense hβ
    obtain ⟨β', hβ', hβb'⟩ := exists_countable_bound (N := (N.extend _ hG).carrier)
      (R := fun v γ ↦ γ = ht (fst (apply r v))) (trans h1 hα) hαc
      (.eq' (.var 1) (defTerm_ht (defTerm_fst (defTerm_apply hrL (.var 0))))) fun v h ↦
        ⟨_, hω.symm ▸ hht (hgm.mp (hv h).1), rfl⟩
    rw [hω] at hβ'
    obtain ⟨δ', hδ', hβδ', hpδ'⟩ := exists_common hβ' (hht hp)
    obtain ⟨δ, hδ, hδδ, hγδ⟩ := exists_common hδ' hγ₀
    have hβδ := hβδ'.trans hδδ
    have hpδ := hpδ'.trans hδδ
    obtain ⟨q, hq, -, -, y, hy, hyB⟩ := hdense hδ
    refine ⟨ZFSet.pair p y, ZFSet.pair_mem_prod.mpr ⟨hc hp, hsup hq hy⟩, ?_, fun v h z _ hz ↦ ?_⟩
    · rw [fst_pair, snd_pair]
      exact ⟨hgm.mpr hp, ⟨q, hgm.mpr hq, hy⟩, ⟨hmp, fun h ↦ hγt δ hδ hγδ y h hyB⟩,
        S.up hyB (S.seq_reals (hht hp)) (S.seq_le hδ hpδ (hht hp))⟩
    · obtain rfl := apply_eq_of_mem hrF hz
      rw [fst_pair, snd_pair]
      obtain ⟨hv₁, ⟨q', hq', hyq'⟩, -⟩ := hv h
      constructor
      · obtain ⟨γ, hγ, h'⟩ := hβb v h
        have hγ1 := hO.isTransitive.mem_trans hγ hβ
        exact (hdich hp (hgm.mp hq') hyq').resolve_right fun hi ↦ h' (S.up hi (S.seq_reals hγ1)
          (S.seq_le (hht hp) (fun _ h ↦ hβp ((hO.mem hβ).isTransitive _ hγ h)) hγ1))
      · obtain ⟨γ, hγ, rfl⟩ := hβb' v h
        have h3 := hht (hgm.mp hv₁)
        exact S.up hyB (S.seq_reals h3) (S.seq_le hδ
          (fun _ h ↦ hβδ ((hO.mem hβ').isTransitive _ hγ h)) h3)
  obtain ⟨hfL, hff⟩ := (mem_funsIn h1 hY).mp hf
  have hfF := isFunction_of_isFunc hff
  have hfp {ξ} (hξ : ξ ∈ aleph1In N.carrier) : ZFSet.pair ξ (apply f ξ) ∈ f :=
    pair_apply_mem hfF ((dom_eq_of_isFunc hff).symm ▸ hξ)
  have hfG {ξ} (hξ : ξ ∈ aleph1In N.carrier) : fst (apply f ξ) ∈ G := hgm.mp (hstep ξ hξ).1.1
  have hlater {η ξ} (hη : η ∈ aleph1In N.carrier) (hξ : ξ ∈ η) :=
    have hξ' := hO.isTransitive.mem_trans hξ hη
    (hstep η hη).2 ξ hξ _ (apply_mem_codomain hff hξ') (pair_mem_restrict.mpr ⟨hfp hξ', hξ⟩)
  -- the pairs of far sets
  have hft {n} : DefTerm (N.extend _ hG).carrier fun ρ : ℕ → ZFSet.{u} ↦ fst (apply f (ρ n)) :=
    defTerm_fst (defTerm_apply hfL (.var n))
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (P := fun ξ t ↦
      ZFSet.pair (fst t) (snd t) ∈ R ∧ (∀ y ∈ sup (fst (apply f ξ)),
        y ∉ sup p₀ → ZFSet.pair y (fst t) ∈ k) ∧
          AlmostSubset (apply B (ht (fst (apply f ξ)))) (snd t))
    h1 (prod_mem hr hr) (.and (.mem' (.pair (defTerm_fst (.var 1)) (defTerm_snd (.var 1)))
      (.const hR)) (.and (.ball' (defTerm_sup hft) (.imp
        (.not (.mem' (.var 0) (.const (hsub htV))))
        (.mem' (.pair (.var 0) (defTerm_fst (.var 2))) (.const hk)))) (definable2_almostSubset.app
          (defTerm_apply hB (defTerm_ht hft)) (defTerm_snd (.var 1))))) fun ξ hξ ↦ by
      obtain ⟨W, hW, b, hb, h2, h3, h4⟩ := (mem_jconds (hc (hfG hξ))).2.2.2.2 m
        (hstep ξ hξ).1.2.2.1.1
      rw [fst_pair] at h2
      rw [snd_pair, fst_pair] at h3
      exact ⟨ZFSet.pair W b, ZFSet.pair_mem_prod.mpr ⟨hW, hb⟩, by rwa [fst_pair, snd_pair],
        by rwa [fst_pair], by rwa [snd_pair]⟩
  have hTm {ξ} (hξ : ξ ∈ aleph1In N.carrier) :
      fst (apply F ξ) ∈ reals N.carrier ∧ snd (apply F ξ) ∈ reals N.carrier := by
    obtain ⟨W, hW, b, hb, h⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hFf hξ)
    rw [h, fst_pair, snd_pair]
    exact ⟨hW, hb⟩
  obtain ⟨F₁, hF₁, hFf₁, hFs₁⟩ := exists_selector_of_definable
    (P := fun ξ W ↦ W = fst (apply F ξ)) h1 hr
    (.eq' (.var 1) (defTerm_fst (defTerm_apply hF (.var 0)))) fun ξ hξ ↦ ⟨_, (hTm hξ).1, rfl⟩
  obtain ⟨F₂, hF₂, hFf₂, hFs₂⟩ := exists_selector_of_definable
    (P := fun ξ W ↦ W = snd (apply F ξ)) h1 hr
    (.eq' (.var 1) (defTerm_snd (defTerm_apply hF (.var 0)))) fun ξ hξ ↦ ⟨_, (hTm hξ).2, rfl⟩
  have hpt {η} (hη : η ∈ aleph1In N.carrier) : snd (apply f η) ∈ aleph1In N.carrier :=
    let ⟨q, hq, h⟩ := (hstep η hη).1.2.1
    hsup (hgm.mp hq) h
  refine ⟨F₁, hF₁, F₂, hF₂, S.toUltraList.isFreeSequenceOn hFf₁ hFf₂ (fun ξ hξ ↦ ?_)
    fun η hη ↦ ⟨_, hpt hη, fun ξ hξ ↦ ⟨fun hs ↦ ?_, fun hηξ ↦ ?_⟩⟩⟩
  · rw [hFs₁ ξ hξ, hFs₂ ξ hξ]
    exact (hFs ξ hξ).1
  · rw [hFs₂ ξ hξ]
    refine S.up (?_ : In k _ (apply B (ht (fst (apply f ξ))))) (hTm hξ).2 (hFs ξ hξ).2.2
    rcases ZFSet.IsOrdinal.mem_trichotomous (hO.mem hξ) (hO.mem hη) with h | rfl | h
    · exact (hlater hη h).2
    · exact (hstep _ hη).1.2.2.2
    · exact (ZFSet.mem_irrefl _ (hs h)).elim
  · rw [hFs₁ ξ hξ]
    exact (hFs ξ hξ).2.1 _ (hlater hξ hηξ).1 (hstep η hη).1.2.2.1.2


end TopologyByExample.Forcing.FarRelationRows.Joint

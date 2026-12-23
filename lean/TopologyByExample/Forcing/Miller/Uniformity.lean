/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Spec
public import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.Laver.TailValues
import TopologyByExample.Forcing.Miller.IterationReaping
import TopologyByExample.Forcing.Miller.CardinalsReaping
import TopologyByExample.Forcing.Proper.LaverSlalomFinite
public import TopologyByExample.Forcing.TreeIteration.Local
public import TopologyByExample.Forcing.TreeIteration.Miller
public import TopologyByExample.Forcing.TreeIteration.ScheduleFusion
import Mathlib.Data.Set.Finite.Powerset
import Mathlib.Data.Set.Finite.Range
import all TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Examples.DominatingNumberBase
import all TopologyByExample.Forcing.Miller.CardinalsReaping
import all TopologyByExample.Forcing.Sacks.Localize
import all TopologyByExample.Forcing.Sacks.Luzin

/-!
# The uniformity of category in the Miller model

Let `M` satisfy CH and let `N` be its extension by the countable support iteration of Miller
forcing of length `ω₂`. The set of reals of `M` has size `ℵ₁` in `N`, and it is not meagre there.
So the least size of a nonmeagre set of reals is `ℵ₁` in `N`.

The proof has two inputs. The first is the Laver property with prescribed widths: if `g` in `N` is
bounded by a function of `M`, then `M` has sets `A n` with `g n ∈ A n` and with at most
`millerWidth n ^ (n * n)` members. This holds because stage `n` of a fusion protects at most
`n * n` coordinates. The second is a P-point `U` of `M` which still generates an ultrafilter in `N`.
It gives, for each `f` in `N`, a set `b ∈ U` with infinitely many `n ∈ b` for which some `c ≥ n`
has `f c < e n`, where `e n` is the next member of `b` after `n`.

Let countably many nowhere dense trees be given in `N`. Choose a chain `s 0 ⊂ s 1 ⊂ …` of finite
binary sequences in `N` such that, for every tree and all large `i`, a real which contains
`s (i + 1) \ s i` is not in the body of the tree. Fix in `M` a function `V` which grows faster than
the widths, and apply the second input to `f c`, the length of `s (V (c + 1))`. For infinitely many
`n ∈ b`, the part `z n` of the chain below `e n` then has many more members than `A n`, where the
sets `A n` are given by the first input for the codes of the finite sequences `z n`.

In `M`, consider all chains of length at most `e n` with codes in `A n` and enough members. One
binary sequence `x n` of length `e n` contains, above `n`, a complete difference of successive
members of each: take the difference which ends first, and use up one step of each other chain.
The intervals from `n` to `e n`, for `n ∈ b`, are disjoint, so the sequences `x n` on these
intervals define one real of `M`. It contains `s (i + 1) \ s i` for infinitely many `i`, and so it
avoids every tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace MillerUniformity

/-! ### The Laver property with prescribed widths -/

section Fusion

open TreeIterSchedule

variable [TreeIteration.{u}]

/-- A fusion step which also records that the history at stage `n` has length `n`. The first
step ignores the given history and starts from the empty one. -/
private def CountedStep (M : CTM.{u}) {β : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (n u h q h' : ZFSet.{u}) : Prop :=
  (n = ∅ → Step M hβ R n u n q h' ∧ dom h' = insert n n) ∧
    (n ≠ ∅ → dom h = n → Step M hβ R n u h q h' ∧ dom h' = insert n n)

/-- Fusion meeting a sequence of requirements, where at most `n * n` coordinates have to be
protected at stage `n`. -/
private theorem fusion_meet_counted (M : CTM.{u}) {β p : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hp : p ∈ (csIterPoset M (TreeIteration.spec M) hβ).P)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R)
    (hm : ∀ n ∈ ZFSet.omega, ∀ q r, (csIterPoset M (TreeIteration.spec M) hβ).Le r q →
      R n q → R n r)
    (hs : ∀ (n : ℕ) u, (csIterPoset M (TreeIteration.spec M) hβ).Le u p →
      ∀ F : Finset ZFSet.{u}, F.card ≤ n * n → (∀ ξ ∈ F, ξ ∈ dom u) →
      ∃ q, (csIterPoset M (TreeIteration.spec M) hβ).Le q u ∧
        (∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ F → TreeIterKeep M hξ (zfNat n) q u) ∧
          R (zfNat n) q) :
    ∃ q, (csIterPoset M (TreeIteration.spec M) hβ).Le q p ∧ ∀ n ∈ ZFSet.omega, R n q := by
  classical
  let P := csIterPoset M (TreeIteration.spec M) hβ
  let A := ZFSet.sep (fun u ↦ P.Le u p) P.P
  let B := finSeqs (rows M.carrier β)
  have hβM := csIter_mem_M (TreeIteration.spec M) hβ
  have hA : A ∈ M.carrier := by
    have h : Definable1 M.carrier (fun u ↦ P.Le u p) :=
      ((P.delta0_le 1 0).spec (M.model.trans P.P_mem hp)).toDefinable
    exact sep_mem_of_definable h P.P_mem
  have hB : B ∈ M.carrier := finSeqs_mem_of_mem (rows_mem hβM)
  have hpA : p ∈ A := ZFSet.mem_sep.mpr ⟨hp, .refl hp⟩
  have he : (∅ : ZFSet.{u}) ∈ B := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  have hd₀ : dom (∅ : ZFSet.{u}) = ∅ := by
    ext x
    exact ⟨fun hx ↦ (ZFSet.notMem_empty _ (mem_dom.mp hx).choose_spec).elim,
      fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
  have hdef : DefinablePred M.carrier
      (fun ρ ↦ CountedStep M hβ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
    ((PureDelta0.isEmpty 0).toDefinablePred.imp
      (((step_def M hβ hR).reindex (fun | 0 => 0 | 1 => 1 | 2 => 0 | 3 => 3 | _ => 4)).and
        (pureDelta0_dom_eq_succ 4 0).toDefinablePred)).and
      ((PureDelta0.isEmpty 0).toDefinablePred.not.imp
        ((pureDelta0_dom_eq 2 0).toDefinablePred.imp
          ((step_def M hβ hR).and (pureDelta0_dom_eq_succ 4 0).toDefinablePred)))
  have adv (i : ℕ) (u h : ZFSet.{u}) (hu : u ∈ A) (hh : h ∈ B) (hdh : dom h = zfNat i) :
      ∃ q ∈ A, ∃ h' ∈ B, Step M hβ R (zfNat i) u h q h' ∧
        dom h' = insert (zfNat i) (zfNat i) := by
    obtain ⟨hu, hup⟩ := ZFSet.mem_sep.mp hu
    have hspec := (mem_csIterP (TreeIteration.spec M) hβ).mp hu
    obtain ⟨f, hfM, hF, hi⟩ := hspec.2.2.2.1
    have hr : f ∈ rows M.carrier β := by
      refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn (prod_mem hβM omega_mem)).mpr ⟨hfM, ?_⟩, ?_⟩
      · intro z hz
        obtain ⟨ξ, hξ, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hspec.2.2.1 hξ, hk⟩
      intro ξ _ η _ k hk hξ hη
      exact hi ξ (ZFSet.pair_mem_prod.mp (hF.1 hξ)).1 η
        (ZFSet.pair_mem_prod.mp (hF.1 hη)).1 k hk hξ hη
    have hrec : Records u h (consFinSeq f h) := by
      obtain ⟨m, hm, hx⟩ := mem_finSeqs.mp hh
      have hd : dom h ∈ ZFSet.omega := (dom_eq_of_isFunc hx).symm ▸ hm
      refine ⟨fun g hg ↦ ?_, f, mem_ran.mpr ⟨_, ZFSet.mem_insert _ _⟩, fun ξ hξ ↦ ?_⟩
      · obtain ⟨k, hk⟩ := mem_ran.mp hg
        exact mem_ran.mpr ⟨insert k k, (mem_consFinSeq
          ⟨dom h, hd, (isFunction_of_isFunc hx).isFunc_dom_ran⟩).mpr (.inr ⟨k, g, hk, rfl⟩)⟩
      obtain ⟨k, hk, -⟩ := hF.2 ξ hξ
      exact ⟨k, (ZFSet.pair_mem_prod.mp (hF.1 hk)).2, hk⟩
    have hf := finite_marked hspec.2.2.1 hh i
    obtain ⟨q, hq, hkeep, hrq⟩ := hs i u hup hf.toFinset (card_marked_le hspec.2.2.1 hh hdh)
      (fun _ hx ↦ (hf.mem_toFinset.mp hx).1)
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq.mem_left, hq.trans hup⟩, _, consFinSeq_mem_finSeqs hr hh,
      ⟨hq, hrq, hrec, fun ξ _ h hξ ↦ hkeep ξ hξ (hf.mem_toFinset.mpr h)⟩,
      dom_consFinSeq_zfNat hh hdh⟩
  have ht : ∀ n ∈ ZFSet.omega, ∀ u ∈ A, ∀ h ∈ B,
      ∃ q ∈ A, ∃ h' ∈ B, CountedStep M hβ R n u h q h' := by
    intro n hn u hu h hh
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    by_cases h0 : zfNat.{u} i = ∅
    · obtain ⟨q, hq, h', hh', hs⟩ := adv i u ∅ hu he (hd₀.trans h0.symm)
      refine ⟨q, hq, h', hh', fun _ ↦ ?_, fun h ↦ (h h0).elim⟩
      rw [h0] at hs ⊢
      exact hs
    by_cases hdh : dom h = zfNat i
    · obtain ⟨q, hq, h', hh', hs⟩ := adv i u h hu hh hdh
      exact ⟨q, hq, h', hh', fun h ↦ (h0 h).elim, fun _ _ ↦ hs⟩
    exact ⟨u, hu, h, hh, fun h ↦ (h0 h).elim, fun _ h ↦ (hdh h).elim⟩
  obtain ⟨s, hsM, hsF, hs0, g, hg⟩ := exists_sequence_with_state hA hB hpA he hdef ht
  let g' (i : ℕ) := if i = 0 then ∅ else g i
  have hne (i : ℕ) : zfNat.{u} (i + 1) ≠ ∅ :=
    fun h ↦ ZFSet.notMem_empty (zfNat.{u} i) (h ▸ zfNat_mem_iff.mpr i.lt_succ_self)
  have hdom (i : ℕ) : dom (g (i + 1)) = zfNat (i + 1) := by
    induction i with
    | zero => exact ((hg 0).1 rfl).2
    | succ i ih => exact ((hg (i + 1)).2 (hne i) ih).2
  have hstep (i : ℕ) : Step M hβ R (zfNat i) (apply s (zfNat i)) (g' i)
      (apply s (zfNat (i + 1))) (g' (i + 1)) := by
    cases i with
    | zero => exact ((hg 0).1 rfl).1
    | succ i => exact ((hg (i + 1)).2 (hne i) (hdom i)).1
  have hF : ZFSet.IsFunc ZFSet.omega P.P s := by
    refine ⟨fun z hz ↦ ?_, hsF.2⟩
    obtain ⟨i, hi, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.sep_subset hq⟩
  have hd : ∀ n ∈ ZFSet.omega, P.Le (apply s (insert n n)) (apply s n) := by
    intro n hn
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact (hstep i).1
  obtain ⟨q, -, -, hq⟩ := treeIterFusion M hβ hsM hF hd (eventual M hβ hF g' hstep)
  refine ⟨q, hs0 ▸ hq _ ZFSet.omega_zero, fun n hn ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
  exact hm _ hn _ q (hq _ (zfNat_mem_omega (i + 1))) (hstep i).2.1

end Fusion

section Localization

open TailLocalization TreeIterLocal

attribute [local instance] millerTreeIteration

/-- A finite list of values suffices at one coordinate. -/
private theorem narrow (N : CTM.{u}) {p τ m : ZFSet.{u}} (hp : p ∈ (millerIterPoset N).P)
    (ht : τ ∈ N.carrier) (n : ℕ) (hm : m ∈ ZFSet.omega)
    (F : Finset ZFSet.{u}) (hF : ∀ ξ ∈ F, ξ ∈ dom p) :
    ∃ q, (millerIterPoset N).Le q p ∧
      (∀ ξ (hξ : ξ ∈ aleph2In N.carrier), ξ ∈ F → TreeIterKeep N hξ (zfNat n) q p) ∧
      ∃ A ∈ N.carrier, A ⊆ insert m m ∧
        HasInjectionIn N.carrier A (zfNat (millerWidth n ^ F.card)) ∧
          Small (millerIterPoset N) τ (zfNat n) m A q := by
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm
  let P := millerIterPoset N
  let c (i : Fin (j + 1)) := zfNat.{u} i.val
  let D (i : Fin (j + 1)) := ZFSet.sep (Colour P τ (zfNat n) (zfNat j) (c i)) P.P
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hnat (k) := trans hw (zfNat_mem_omega k)
  have hD (i) : D i ∈ N.carrier :=
    sep_mem_of_definable (P := Colour P τ (zfNat n) (zfNat j) (c i))
      ((((colour_def P ht).spec (hnat n)).spec (hnat j)).spec (hnat i.val)) P.P_mem
  have hd : IsPredenseBelow P (colours D) p := by
    intro u hu
    by_cases h : Excludes P τ (zfNat n) (zfNat j) u
    · exact ⟨u, mem_colours.mpr ⟨0, ZFSet.mem_sep.mpr ⟨hu.mem_left, .inr h⟩⟩,
        .of_le (.refl hu.mem_left)⟩
    unfold Excludes at h
    obtain ⟨v, hv, hvu, a, ha, haj, ha'⟩ := not_not.mp h
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp ha
    let k : Fin (j + 1) := ⟨i, Nat.lt_succ_of_le (zfNat_subset_iff.mp haj)⟩
    exact ⟨v, mem_colours.mpr ⟨k, ZFSet.mem_sep.mpr ⟨hv, .inl ha'⟩⟩, v, hv, hvu, .refl hv⟩
  obtain ⟨q, hq, hk, f, hf⟩ := treeIter_keep_predense N (ZFSet.mem_insert _ _) hp n F hF D hD hd
  have hcf (i) : (c ∘ f) i ∈ N.carrier := hnat (f i).val
  refine ⟨q, hq, hk, ZFSet.range (c ∘ f), finite_range_mem hcf,
    ?_, hasInjectionIn_fin_range hcf, ?_⟩
  · intro a ha
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp ha
    exact zfNat_mem_iff.mpr (f i).isLt
  intro u _ hu
  obtain ⟨v, hv, r, hr, hru, hrv⟩ := hf u hu
  obtain ⟨i, hi⟩ := mem_colours.mp hv
  exact ⟨r, hr, hru, _, ZFSet.mem_range_self (f := c ∘ f) i,
    Colour.mono (ZFSet.mem_sep.mp hi).2 hrv⟩

/-- The set `A` contains few possible values at `n`, with bounds given by `f` and `w`. -/
private def ListAt (N : CTM.{u}) (f w τ n q A : ZFSet.{u}) : Prop :=
  ∃ m ∈ ZFSet.omega, ZFSet.pair n m ∈ f ∧ ∃ b ∈ ZFSet.omega, ZFSet.pair n b ∈ w ∧
    A ⊆ insert m m ∧ HasInjectionIn N.carrier A b ∧ Small (millerIterPoset N) τ n m A q

private theorem listAt_def (N : CTM.{u}) {f w τ : ZFSet.{u}} (hf : f ∈ N.carrier)
    (hw : w ∈ N.carrier) (ht : τ ∈ N.carrier) : Definable3 N.carrier (ListAt N f w τ) := by
  have h := N.model.trans
  have he := nonempty (M := N.carrier)
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hsub : DefinablePred N.carrier (fun ρ ↦ ρ 4 ⊆ insert (ρ 1) (ρ 1)) := by
    refine (PureDelta0.ball 4 ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).toDefinablePred.of_iff
      fun ρ _ ↦ ?_
    exact ⟨fun hh _ ha ↦ ZFSet.mem_insert_iff.mpr (hh _ ha),
      fun hh _ ha ↦ ZFSet.mem_insert_iff.mp (hh ha)⟩
  exact DefinablePred.bex_const h hω ((Delta0Pred.pair_mem_const h he hf 1 0).toDefinable.and
    (DefinablePred.bex_const h hω ((Delta0Pred.pair_mem_const h he hw 2 0).toDefinable.and
      (hsub.and ((DefinablePred.ex (Delta0Pred.isInjection h he 5 1 0).toDefinable).and
        ((small_def (millerIterPoset N) ht).reindex
          fun | 0 => 2 | 1 => 1 | 2 => 4 | _ => 3))))))

/-- The Laver property for the Miller iteration. The width of the slalom is any function in the
ground model above the number of colours used at each fusion level. -/
private theorem localization (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (millerIterPoset M) G) {f g w : ZFSet.{u}} (hf : f ∈ omegaFunsIn M.carrier)
    (hw : w ∈ omegaFunsIn M.carrier) (hwb : ∀ n : ℕ, ∀ b : ℕ, apply w (zfNat n) = zfNat b →
      millerWidth n ^ (n * n) ≤ b)
    (hg : g ∈ omegaFunsIn (M.extend _ hG).carrier)
    (hgf : ∀ n ∈ ZFSet.omega, apply g n ⊆ apply f n) :
    ∃ A ∈ M.carrier, ZFSet.IsFunc ZFSet.omega (powersetIn M.carrier ZFSet.omega) A ∧
      ∀ n ∈ ZFSet.omega, apply g n ∈ apply A n ∧
        HasInjectionIn M.carrier (apply A n) (apply w n) := by
  let P := millerIterPoset M
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨hfM, hfF⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨hwM, hwF⟩ := mem_omegaFunsIn.mp hw
  obtain ⟨⟨τ, hτ, hτn, rfl⟩, hgF⟩ := mem_omegaFunsIn.mp hg
  have hL := listAt_def M hfM hwM hτ
  let R (n q : ZFSet.{u}) := ∃ A ∈ M.carrier, ListAt M f w τ n q A
  have hR : Definable2 M.carrier R :=
    DefinablePred.ex (hL.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))
  have hall : Definable1 M.carrier (fun q ↦ ∀ n ∈ ZFSet.omega, R n q) :=
    DefinablePred.ball_const M.model.trans hω hR
  obtain ⟨q, hq, hRq, -⟩ := hG.meets_definable_denseBelow hG.one_mem hall fun v hv _ ↦ by
    obtain ⟨q, hq, h⟩ := fusion_meet_counted M (ZFSet.mem_insert _ _) hv hR
      (fun n _ q r hle ⟨A, hA, m, hm, hfm, b, hb, hwb, hs, hi, hl⟩ ↦
        ⟨A, hA, m, hm, hfm, b, hb, hwb, hs, hi, hl.mono hle⟩) (fun n u hu F hF hFd ↦ by
      have hn : zfNat.{u} n ∈ ZFSet.omega := zfNat_mem_omega n
      obtain ⟨b, hb⟩ := mem_omega_iff.mp (apply_mem_codomain hwF hn)
      obtain ⟨q, hq, hk, A, hA, hs, hi, hl⟩ :=
        narrow M hu.mem_left hτ n (apply_mem_codomain hfF hn) F hFd
      have hle : millerWidth n ^ F.card ≤ b :=
        (Nat.pow_le_pow_right (Nat.pow_pos n.succ_pos) hF).trans (hwb n b hb)
      have hnat (k) : zfNat.{u} k ∈ M.carrier := trans hω (zfNat_mem_omega k)
      exact ⟨q, hq, hk, A, hA, _, apply_mem_codomain hfF hn,
        pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hn), _,
        zfNat_mem_omega b, hb ▸ pair_apply_mem (isFunction_of_isFunc hwF)
          ((dom_eq_of_isFunc hwF).symm ▸ hn), hs, hasInjectionIn_trans hA (hnat _) (hnat b) hi
            (hasInjectionIn_of_subset (hnat _) (zfNat_subset_iff.mpr hle)), hl⟩)
    exact ⟨q, hq.mem_left, hq, h⟩
  have hqM := M.model.trans P.P_mem (hG.subset hq)
  have hsub {n A : ZFSet.{u}} (h : ListAt M f w τ n q A) : A ⊆ ZFSet.omega := by
    obtain ⟨m, hm, -, _, -, -, hs, -⟩ := h
    intro a ha
    rcases ZFSet.mem_insert_iff.mp (hs ha) with rfl | h
    · exact hm
    exact isOrdinal_omega.isTransitive _ hm h
  obtain ⟨A, hA, hAF, hs⟩ := exists_selector_of_definable hω (powersetIn_mem hω)
    (P := fun n A ↦ ListAt M f w τ n q A) ((hL.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hqM)
    (fun n hn ↦ by
      obtain ⟨A, hA, h⟩ := hRq n hn
      exact ⟨A, (mem_powersetIn hω).mpr ⟨hA, hsub h⟩, h⟩)
  refine ⟨A, hA, hAF, fun n hn ↦ ?_⟩
  obtain ⟨m, hm, hfm, b, hb, hwb, hAm, hi, hl⟩ := hs n hn
  have hem := apply_eq_of_mem (isFunction_of_isFunc hfF) hfm
  have heb := apply_eq_of_mem (isFunction_of_isFunc hwF) hwb
  refine ⟨Small.read hG hτ hτn hgF hq hn hm ?_ hAm hl (hem ▸ hgf n hn), heb.symm ▸ hi⟩
  exact ((mem_powersetIn hω).mp (apply_mem_codomain hAF hn)).1

end Localization

/-! ### Finite binary sequences -/

section Splice

variable {a b s : ZFSet.{u}} {k v v' : ZFSet.{u}}

private theorem seq_dom (hs : s ∈ rndBinSeqs.{u}) : ∃ n : ℕ, dom s = zfNat n := by
  obtain ⟨_, hn, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨n, dom_eq_of_isFunc hf⟩

private theorem seq_isFunc (hs : s ∈ rndBinSeqs.{u}) : ZFSet.IsFunc (dom s) (zfNat 2) s := by
  obtain ⟨_, _, hf⟩ := mem_finSeqs.mp hs
  rwa [dom_eq_of_isFunc hf]

private theorem seq_unique (hs : s ∈ rndBinSeqs.{u}) (h : ZFSet.pair k v ∈ s)
    (h' : ZFSet.pair k v' ∈ s) : v = v' :=
  (isFunction_of_isFunc (seq_isFunc hs)).2 _ _ _ h h'

private theorem seq_pair (hs : s ∈ rndBinSeqs.{u}) {p : ZFSet.{u}} (hp : p ∈ s) :
    ∃ k ∈ dom s, ∃ v ∈ zfNat 2, p = ZFSet.pair k v := ZFSet.mem_prod.mp ((seq_isFunc hs).1 hp)

/-- The initial segment of a function with values in 2. -/
private theorem cut {f d : ZFSet.{u}} (hf : ZFSet.IsFunc d (zfNat 2) f) {n : ℕ}
    (hn : zfNat n ⊆ d) : ∃ q ∈ rndBinSeqs.{u}, q ⊆ f ∧ dom q = zfNat n := by
  have hF : ZFSet.IsFunc (zfNat n) (zfNat 2) (restrict f (zfNat n)) := by
    refine ⟨fun p hp ↦ ?_, fun k hk ↦ ?_⟩
    · obtain ⟨hp, k, hk, v, rfl⟩ := mem_restrict.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hk, (ZFSet.pair_mem_prod.mp (hf.1 hp)).2⟩
    obtain ⟨v, hv, hu⟩ := hf.2 k (hn hk)
    exact ⟨v, mem_restrict.mpr ⟨hv, k, hk, v, rfl⟩, fun y hy ↦ hu y (mem_restrict.mp hy).1⟩
  exact ⟨_, mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, hF⟩, fun _ h ↦ (mem_restrict.mp h).1,
    dom_eq_of_isFunc hF⟩

/-- Replace an initial segment of a longer sequence. -/
private theorem splice (ha : a ∈ rndBinSeqs.{u}) (hb : b ∈ rndBinSeqs.{u}) (h : dom a ⊆ dom b) :
    ∃ c ∈ rndBinSeqs.{u}, a ⊆ c ∧ dom c = dom b ∧
      (∀ k v, ZFSet.pair k v ∈ c → ZFSet.pair k v ∈ a ∨ (ZFSet.pair k v ∈ b ∧ k ∉ dom a)) ∧
        ∀ k v, ZFSet.pair k v ∈ b → k ∉ dom a → ZFSet.pair k v ∈ c := by
  let c := a ∪ ZFSet.sep (fun p ↦ ∀ k v, p = ZFSet.pair k v → k ∉ dom a) b
  have hc (k v) : ZFSet.pair k v ∈ c ↔
      ZFSet.pair k v ∈ a ∨ (ZFSet.pair k v ∈ b ∧ k ∉ dom a) := by
    rw [ZFSet.mem_union, ZFSet.mem_sep]
    refine or_congr_right (and_congr_right fun _ ↦ ⟨fun h ↦ h _ _ rfl, fun h x y he ↦ ?_⟩)
    exact (ZFSet.pair_inj.mp he).1 ▸ h
  have hF : ZFSet.IsFunc (dom b) (zfNat 2) c := by
    refine ⟨fun p hp ↦ ?_, fun k hk ↦ ?_⟩
    · rcases ZFSet.mem_union.mp hp with hp | hp
      · obtain ⟨k, hk, v, hv, rfl⟩ := seq_pair ha hp
        exact ZFSet.pair_mem_prod.mpr ⟨h hk, hv⟩
      · exact (seq_isFunc hb).1 (ZFSet.mem_sep.mp hp).1
    by_cases hka : k ∈ dom a
    · obtain ⟨v, hv⟩ := mem_dom.mp hka
      exact ⟨v, (hc k v).mpr (.inl hv), fun y hy ↦
        seq_unique ha (((hc k y).mp hy).resolve_right fun h ↦ h.2 hka) hv⟩
    obtain ⟨v, hv⟩ := mem_dom.mp hk
    exact ⟨v, (hc k v).mpr (.inr ⟨hv, hka⟩), fun y hy ↦
      seq_unique hb (((hc k y).mp hy).resolve_left fun h ↦ hka (mem_dom.mpr ⟨y, h⟩)).1 hv⟩
  obtain ⟨n, hn⟩ := seq_dom hb
  exact ⟨c, mem_finSeqs.mpr ⟨dom b, hn ▸ zfNat_mem_omega n, hF⟩,
    fun _ h ↦ ZFSet.mem_union.mpr (.inl h), dom_eq_of_isFunc hF, fun k v ↦ (hc k v).mp,
      fun k v h h' ↦ (hc k v).mpr (.inr ⟨h, h'⟩)⟩

/-- Every sequence containing `q` and all of `s' \ s` leaves the tree `T`. -/
private def Blocks (s q T s' : ZFSet.{u}) : Prop :=
  ∀ r ∈ rndBinSeqs.{u}, q ⊆ r → (∀ p ∈ s', p ∈ s ∨ p ∈ r) → ∃ r' ∈ rndBinSeqs.{u}, r' ⊆ r ∧ r' ∉ T

/-- One extension of `s` handles finitely many initial segments and nowhere dense trees. -/
private theorem exists_blocks {s₀ : ZFSet.{u}}
    (hs₀ : s₀ ∈ rndBinSeqs.{u}) (hss : s ⊆ s₀) (Z : Finset (ZFSet.{u} × ZFSet.{u}))
    (hZ : ∀ z ∈ Z, z.1 ∈ rndBinSeqs ∧ dom z.1 = dom s ∧ IsNowhereDenseTree z.2) :
    ∃ s' ∈ rndBinSeqs.{u}, s₀ ⊆ s' ∧ ∀ z ∈ Z, Blocks s z.1 z.2 s' := by
  classical
  induction Z using Finset.induction_on with
  | empty => exact ⟨s₀, hs₀, fun _ h ↦ h, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  | @insert z Z _ ih =>
    obtain ⟨s₁, h₁, h01, hb⟩ := ih fun z hz ↦ hZ z (Finset.mem_insert_of_mem hz)
    obtain ⟨hq, hdq, hT⟩ := hZ z (Finset.mem_insert_self _ _)
    have hd01 : dom s ⊆ dom s₁ := finSeqs_subset_dom_of_subset fun _ h ↦ h01 (hss h)
    obtain ⟨c₁, hc₁, hqc, hdc, -, hc⟩ := splice hq h₁ (hdq ▸ hd01)
    obtain ⟨t, ht, hct, htT⟩ := hT.2 c₁ hc₁
    have hdt : dom s₁ ⊆ dom t := hdc ▸ finSeqs_subset_dom_of_subset hct
    obtain ⟨c₂, hc₂, h12, -, -, hc'⟩ := splice h₁ ht hdt
    refine ⟨c₂, hc₂, fun _ h ↦ h12 (h01 h), fun y hy ↦ ?_⟩
    rcases Finset.mem_insert.mp hy with rfl | hy
    · intro r hr hqr hsr
      refine ⟨t, ht, fun p hp ↦ ?_, htT⟩
      obtain ⟨k, hk, v, -, rfl⟩ := seq_pair ht hp
      by_cases hk₁ : k ∈ dom s₁
      · obtain ⟨w, hw⟩ := mem_dom.mp hk₁
        by_cases hks : k ∈ dom s
        · obtain ⟨x, hx⟩ := mem_dom.mp (hdq.symm ▸ hks)
          exact seq_unique ht (hct (hqc hx)) hp ▸ hqr hx
        have hw' := hc k w hw (hdq.symm ▸ hks)
        rw [seq_unique ht hp (hct hw')]
        exact (hsr _ (h12 hw)).resolve_left fun h ↦ hks (mem_dom.mpr ⟨w, h⟩)
      exact (hsr _ (hc' k v hp hk₁)).resolve_left fun h ↦ hk₁ (hd01 (mem_dom.mpr ⟨v, h⟩))
    exact fun r hr hqr hsr ↦ hb y hy r hr hqr fun p hp ↦ hsr p (h12 hp)

/-- One sequence contains a complete step `s z (i + 1) \ s z i` of each of finitely many chains,
if each chain has more steps than there are chains. Use the step which ends first, and remove
one step from every other chain. -/
private theorem exists_hit {ι : Type*} (L : ι → ℕ) (s : ι → ℕ → ZFSet.{u})
    (d : ι → ℕ → ℕ) (m : ℕ) (F : Finset ι)
    (h₁ : ∀ z ∈ F, ∀ i < L z, s z i ∈ rndBinSeqs ∧ dom (s z i) = zfNat (d z i) ∧ d z i ≤ m)
    (h₂ : ∀ z ∈ F, ∀ i, i + 1 < L z → s z i ⊆ s z (i + 1)) (a : ℕ) (k : ι → ℕ)
    (hk : ∀ z ∈ F, k z + F.card < L z ∧ a ≤ d z (k z)) :
    ∃ x ∈ rndBinSeqs.{u}, dom x = zfNat m ∧ ∀ z ∈ F, ∃ i, i + 1 < L z ∧ a ≤ d z i ∧
      ∀ p ∈ s z (i + 1), p ∈ s z i ∨ p ∈ x := by
  classical
  induction hn : F.card generalizing F a k with
  | zero =>
    obtain rfl := Finset.card_eq_zero.mp hn
    exact ⟨_, binSeqOfFin_mem_rndBinSeqs m fun _ ↦ false, dom_binSeqOfFin _ _,
      fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  | succ n ih =>
    obtain ⟨y, hy, hmin⟩ := F.exists_min_image (fun z ↦ d z (k z + 1))
      (Finset.card_pos.mp (hn ▸ n.succ_pos))
    have hyk := hk y hy
    obtain ⟨hyB, hyd, hym⟩ := h₁ y hy (k y + 1) (by omega)
    have hcard : (F.erase y).card = n := by rw [Finset.card_erase_of_mem hy, hn]; rfl
    obtain ⟨x, hx, hdx, hhit⟩ := ih (F.erase y) (fun z hz ↦ h₁ z (Finset.mem_of_mem_erase hz))
      (fun z hz ↦ h₂ z (Finset.mem_of_mem_erase hz)) (d y (k y + 1)) (fun z ↦ k z + 1)
      (fun z hz ↦ by
        have hz' := Finset.mem_of_mem_erase hz
        exact ⟨by have := (hk z hz').1; omega, hmin z hz'⟩) hcard
    obtain ⟨c, hc, hyc, hdc, -, hxc⟩ := splice hyB hx
      (by rw [hyd, hdx]; exact zfNat_subset_iff.mpr hym)
    have hya : a ≤ d y (k y + 1) := by
      refine hyk.2.trans (zfNat_subset_iff.mp ?_)
      rw [← hyd, ← (h₁ y hy (k y) (by omega)).2.1]
      exact finSeqs_subset_dom_of_subset (h₂ y hy _ (by omega))
    refine ⟨c, hc, hdc.trans hdx, fun z hz ↦ ?_⟩
    by_cases hzy : z = y
    · subst z
      exact ⟨k y, by omega, hyk.2, fun p hp ↦ .inr (hyc hp)⟩
    obtain ⟨i, hi, hdi, hp⟩ := hhit z (Finset.mem_erase.mpr ⟨hzy, hz⟩)
    refine ⟨i, hi, hya.trans hdi, fun p hps ↦ or_iff_not_imp_left.mpr fun hpi ↦ ?_⟩
    have hB := (h₁ z hz (i + 1) hi).1
    obtain ⟨j, -, v, -, rfl⟩ := seq_pair hB hps
    refine hxc j v ((hp _ hps).resolve_left hpi) fun hj ↦ hpi ?_
    rw [hyd] at hj
    have hji := zfNat_subset_iff.mpr hdi hj
    rw [← (h₁ z hz i (by omega)).2.1] at hji
    obtain ⟨w, hw⟩ := mem_dom.mp hji
    exact seq_unique hB (h₂ z hz i hi hw) hps ▸ hw

end Splice

/-! ### Bounds for codes in the ground model -/

section Codes

private theorem finite_subsets {a : ZFSet.{u}} (h : {x | x ∈ a}.Finite) : {x | x ⊆ a}.Finite := by
  refine Set.Finite.of_injOn (f := fun x : ZFSet.{u} ↦ {y | y ∈ x}) (t := 𝒫 {x | x ∈ a})
    (fun x hx y hy ↦ hx hy) (fun x _ y _ he ↦ ?_) h.powerset
  exact ZFSet.ext fun z ↦ Set.ext_iff.mp he z

private theorem finite_nat (n : ℕ) : {x | x ∈ zfNat.{u} n}.Finite := by
  refine (Set.finite_range fun i : Fin n ↦ zfNat.{u} i.val).subset fun x hx ↦ ?_
  obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp hx
  exact ⟨⟨i, hi⟩, rfl⟩

private theorem finite_prod {a b : ZFSet.{u}} (ha : {x | x ∈ a}.Finite)
    (hb : {x | x ∈ b}.Finite) : {x | x ∈ ZFSet.prod a b}.Finite := by
  refine (ha.image2 ZFSet.pair hb).subset fun x hx ↦ ?_
  obtain ⟨y, hy, z, hz, rfl⟩ := ZFSet.mem_prod.mp hx
  exact ⟨y, hy, z, hz, rfl⟩

private theorem exists_code_bound {κ K : ZFSet.{u}} (hκ : ZFSet.IsFunc K ZFSet.omega κ)
    {S : Set ZFSet.{u}} (hS : S.Finite) :
    ∃ b : ℕ, ∀ z ∈ S, ∀ a, ZFSet.pair z a ∈ κ → a ∈ zfNat b := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨0, fun _ h ↦ (Set.notMem_empty _ h).elim⟩
  | @insert z S _ _ ih =>
    obtain ⟨b, hb⟩ := ih
    by_cases h : ∃ a, ZFSet.pair z a ∈ κ
    · obtain ⟨a, ha⟩ := h
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hκ.1 ha)).2
      refine ⟨max b (i + 1), fun y hy c hc ↦ ?_⟩
      rcases hy with rfl | hy
      · rw [(isFunction_of_isFunc hκ).2 _ _ _ hc ha]
        exact zfNat_mem_iff.mpr (by omega)
      exact zfNat_subset_iff.mpr (le_max_left _ _) (hb y hy c hc)
    push Not at h
    refine ⟨b, fun y hy c hc ↦ ?_⟩
    rcases hy with rfl | hy
    · exact (h c hc).elim
    exact hb y hy c hc

private theorem finite_level (n : ℕ) :
    {s | s ∈ rndBinSeqs.{u} ∧ dom s ⊆ zfNat n}.Finite :=
  (finite_subsets (finite_prod (finite_nat n) (finite_nat 2))).subset fun s hs p hp ↦ by
    obtain ⟨k, hk, v, hv, rfl⟩ := seq_pair hs.1 hp
    exact ZFSet.pair_mem_prod.mpr ⟨hs.2 hk, hv⟩

private theorem growth (n : ℕ) : 2 ^ (n + 3) ^ 4 ≤ 2 ^ 2 ^ (n + 2) ^ 4 := by
  refine Nat.pow_le_pow_right two_pos ?_
  calc (n + 3) ^ 4 ≤ (2 ^ (n + 2)) ^ 4 := Nat.pow_le_pow_left (Nat.lt_two_pow_self) 4
    _ = 2 ^ ((n + 2) * 4) := (pow_mul _ _ _).symm
    _ ≤ 2 ^ (n + 2) ^ 4 := Nat.pow_le_pow_right two_pos (by
        calc (n + 2) * 4 ≤ (n + 2) * (n + 2) ^ 3 := Nat.mul_le_mul_left _
              ((by decide : 4 ≤ 2 ^ 3).trans (Nat.pow_le_pow_left (by omega) 3))
          _ = (n + 2) ^ 4 := by ring)

private theorem width_le (n : ℕ) : millerWidth n ^ (n * n) ≤ 2 ^ (n + 2) ^ 4 := by
  unfold millerWidth
  rw [← pow_mul]
  calc (n + 1) ^ ((n + 1) * (n * n)) ≤ (2 ^ (n + 1)) ^ ((n + 1) * (n * n)) :=
        Nat.pow_le_pow_left (Nat.lt_two_pow_self).le _
    _ = 2 ^ ((n + 1) * ((n + 1) * (n * n))) := (pow_mul _ _ _).symm
    _ ≤ 2 ^ (n + 2) ^ 4 := Nat.pow_le_pow_right two_pos (by
        calc (n + 1) * ((n + 1) * (n * n)) ≤ (n + 2) * ((n + 2) * ((n + 2) * (n + 2))) := by
              gcongr <;> omega
          _ = (n + 2) ^ 4 := by ring)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A rapidly growing function in the model. Each value exceeds the codes of all binary
sequences whose length is the previous value. -/
private theorem exists_tower : ∃ V ∈ omegaFunsIn M, ∃ v : ℕ → ℕ,
    (∀ n, apply V (zfNat n) = zfNat (v n)) ∧ (∀ n, millerWidth n ^ (n * n) ≤ v n) ∧
      StrictMono v ∧ (∀ n, n ≤ v n) ∧ ∀ n, n + v n ≤ v (n + 1) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨ι, hιM, hι⟩ := isCountableIn_rndBinSeqs (M := M)
  let R (_n x y : ZFSet.{u}) := ∀ s ∈ rndBinSeqs, dom s = x → ∀ c ∈ ZFSet.omega,
    ZFSet.pair s c ∈ ι → c ∈ y
  have hR : Definable3 M R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ s ∈ ρ 3, dom s = ρ 1 → ∀ c ∈ ρ 4,
        ZFSet.pair s c ∈ ρ 5 → c ∈ ρ 2) :=
      PureDelta0.ball 3 ((pureDelta0_dom_eq 0 2).imp (PureDelta0.ball 5
        ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.mem 0 4))))
    refine (h.toDefinable3 [rndBinSeqs, ZFSet.omega, ι] fun p hp ↦ ?_).of_iff fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl <;> assumption
  obtain ⟨V, hV, hVF, h0, hs⟩ := exists_sequence_of_definable hw
    (zfNat_mem_omega (2 ^ 2 ^ 4)) hR (fun _ _ x hx ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
      obtain ⟨b, hb⟩ := exists_code_bound hι.1 (finite_level.{u} n)
      exact ⟨_, zfNat_mem_omega b, fun s hs hd c _ hc ↦ hb s ⟨hs, hd.subset⟩ c hc⟩)
  have hv (n : ℕ) : ∃ k : ℕ, apply V (zfNat n) = zfNat k :=
    mem_omega_iff.mp (apply_mem_codomain hVF (zfNat_mem_omega n))
  choose v hv using hv
  have hstep (n : ℕ) : 2 ^ v n ≤ v (n + 1) := by
    have h := hs _ (zfNat_mem_omega n)
    rw [hv n, show insert (zfNat.{u} n) (zfNat n) = zfNat (n + 1) from rfl, hv (n + 1)] at h
    have hc (f : Fin (v n) → Bool) : ∃ i : Fin (v (n + 1)),
        ZFSet.pair (binSeqOfFin.{u} _ f) (zfNat i.val) ∈ ι := by
      have hf := binSeqOfFin_mem_rndBinSeqs.{u} _ f
      obtain ⟨c, hc, -⟩ := hι.1.2 _ hf
      have hcw := (ZFSet.pair_mem_prod.mp (hι.1.1 hc)).2
      obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp (h _ hf (dom_binSeqOfFin _ f) c hcw hc)
      exact ⟨⟨i, hi⟩, hc⟩
    choose e he using hc
    have hi : Function.Injective e := fun f g hfg ↦ binSeqOfFin_injective _
      (hι.2 _ (binSeqOfFin_mem_rndBinSeqs _ f) _ (binSeqOfFin_mem_rndBinSeqs _ g) _
        (zfNat_mem_omega _) (he f) (hfg ▸ he g))
    simpa using Fintype.card_le_of_injective e hi
  have hbig (n : ℕ) : 2 ^ (n + 2) ^ 4 ≤ v n := by
    induction n with
    | zero => exact (zfNat_injective (h0.symm.trans (hv 0))).le
    | succ n ih => exact (growth n).trans ((Nat.pow_le_pow_right two_pos ih).trans (hstep n))
  have hle (n : ℕ) : n ≤ v n := by
    refine le_trans ?_ (hbig n)
    refine (Nat.le_self_pow (by decide : 4 ≠ 0) n).trans ?_
    exact (Nat.pow_le_pow_left (by omega) 4).trans (Nat.lt_two_pow_self).le
  refine ⟨V, mem_omegaFunsIn.mpr ⟨hV, hVF⟩, v, hv, fun n ↦ (width_le n).trans (hbig n),
    strictMono_nat_of_lt_succ fun n ↦ (Nat.lt_two_pow_self).trans_le (hstep n), hle,
      fun n ↦ le_trans ?_ (hstep n)⟩
  have h1 := hle n
  have h2 : 0 < v n := (Nat.pow_pos two_pos).trans_le (hbig n)
  have h3 : v n < 2 ^ v n := Nat.lt_two_pow_self
  have h4 : 2 ^ v n = 2 * 2 ^ (v n - 1) := by
    rw [← pow_succ', Nat.sub_add_cancel h2]
  have h5 : v n - 1 < 2 ^ (v n - 1) := Nat.lt_two_pow_self
  omega

end Codes

/-! ### Chains of binary sequences -/

section Chains

/-- The length of a finite sequence. -/
private noncomputable def len (s : ZFSet.{u}) : ℕ :=
  open Classical in if h : ∃ n : ℕ, dom s = zfNat n then h.choose else 0

private theorem dom_len {A s : ZFSet.{u}} (hs : s ∈ finSeqs A) : dom s = zfNat (len s) := by
  obtain ⟨_, hn, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have h : ∃ n : ℕ, dom s = zfNat n := ⟨n, dom_eq_of_isFunc hf⟩
  unfold len
  rw [dite_eq_left h]
  exact h.choose_spec

/-- All indices and all lengths of members of the sequence `z` are at most `m`. -/
private def Low (w B m z : ZFSet.{u}) : Prop :=
  ∀ i ∈ w, ∀ s ∈ B, ZFSet.pair i s ∈ z → i ⊆ m ∧ ∀ k ∈ dom s, k ∈ m

/-- The members of the sequence `z` are successive proper end extensions. -/
private def Chain (w B z : ZFSet.{u}) : Prop :=
  ∀ i ∈ w, ∀ i' ∈ w, i' = insert i i → ∀ s ∈ B, ∀ s' ∈ B, ZFSet.pair i s ∈ z →
    ZFSet.pair i' s' ∈ z → s ⊆ s' ∧ ∃ k ∈ w, dom s = k ∧ k ∈ dom s'

/-- The sequence `z` is long: `V (c + 1)` is one of its indices, for some `c` above `n`. -/
private def Rich (w B V n z : ZFSet.{u}) : Prop :=
  ∃ c ∈ w, n ⊆ c ∧ ∃ c' ∈ w, c' = insert c c ∧ ∃ t ∈ w, ZFSet.pair c' t ∈ V ∧
    ∃ s ∈ B, ZFSet.pair t s ∈ z

/-- Above `n`, the set `x` contains the difference of two successive members of `z`. -/
private def Hit (w B n x z : ZFSet.{u}) : Prop :=
  ∃ i ∈ w, ∃ i' ∈ w, i' = insert i i ∧ ∃ s ∈ B, ∃ s' ∈ B, ZFSet.pair i s ∈ z ∧
    ZFSet.pair i' s' ∈ z ∧ (∀ k ∈ n, k ∈ dom s) ∧ ∀ p ∈ s', p ∈ s ∨ p ∈ x

private theorem low_def (w B m z : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Low (ρ w) (ρ B) (ρ m) (ρ z)) :=
  PureDelta0.ball w (PureDelta0.ball (B + 1) ((PureDelta0.pair_mem 1 0 (z + 2)).imp
    ((PureDelta0.subset 1 (m + 2)).and (PureDelta0.ball_dom 0 (PureDelta0.mem 0 (m + 3))))))

private theorem chain_def (w B z : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Chain (ρ w) (ρ B) (ρ z)) :=
  PureDelta0.ball w (PureDelta0.ball (w + 1) ((PureDelta0.isSucc 1 0).imp
    (PureDelta0.ball (B + 2) (PureDelta0.ball (B + 3) ((PureDelta0.pair_mem 3 1 (z + 4)).imp
      ((PureDelta0.pair_mem 2 0 (z + 4)).imp ((PureDelta0.subset 1 0).and
        (PureDelta0.bex (w + 4) ((pureDelta0_dom_eq 2 0).and (PureDelta0.mem_dom 0 1))))))))))

private theorem rich_def (w B V n z : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Rich (ρ w) (ρ B) (ρ V) (ρ n) (ρ z)) :=
  PureDelta0.bex w ((PureDelta0.subset (n + 1) 0).and (PureDelta0.bex (w + 1)
    ((PureDelta0.isSucc 1 0).and (PureDelta0.bex (w + 2) ((PureDelta0.pair_mem 1 0 (V + 3)).and
      (PureDelta0.bex (B + 3) (PureDelta0.pair_mem 1 0 (z + 4))))))))

private theorem hit_def (w B n x z : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Hit (ρ w) (ρ B) (ρ n) (ρ x) (ρ z)) :=
  PureDelta0.bex w (PureDelta0.bex (w + 1) ((PureDelta0.isSucc 1 0).and
    (PureDelta0.bex (B + 2) (PureDelta0.bex (B + 3) ((PureDelta0.pair_mem 3 1 (z + 4)).and
      ((PureDelta0.pair_mem 2 0 (z + 4)).and ((PureDelta0.ball (n + 4) (PureDelta0.mem_dom 0 2)).and
        (PureDelta0.ball 0 ((PureDelta0.mem 0 2).or (PureDelta0.mem 0 (x + 5)))))))))))

private theorem seq_apply {A z : ZFSet.{u}} (hz : z ∈ finSeqs A) {i : ℕ} (hi : i < len z) :
    ZFSet.pair (zfNat i) (apply z (zfNat i)) ∈ z ∧ apply z (zfNat i) ∈ A := by
  obtain ⟨_, _, hf⟩ := mem_finSeqs.mp hz
  have hd : zfNat i ∈ dom z := (dom_len hz).symm ▸ zfNat_mem_iff.mpr hi
  exact ⟨pair_apply_mem (isFunction_of_isFunc hf) hd,
    apply_mem_codomain hf ((dom_eq_of_isFunc hf) ▸ hd)⟩

private theorem Low.le {m i : ℕ} {z : ZFSet.{u}} (h : Low ZFSet.omega rndBinSeqs (zfNat m) z)
    (hz : z ∈ finSeqs rndBinSeqs) (hi : i < len z) : len (apply z (zfNat i)) ≤ m := by
  obtain ⟨hp, hB⟩ := seq_apply hz hi
  have h := (h _ (zfNat_mem_omega i) _ hB hp).2
  rw [dom_len hB] at h
  exact zfNat_subset_iff.mp fun _ hx ↦ h _ hx

private theorem Chain.step {i : ℕ} {z : ZFSet.{u}} (h : Chain ZFSet.omega rndBinSeqs z)
    (hz : z ∈ finSeqs rndBinSeqs) (hi : i + 1 < len z) :
    apply z (zfNat i) ⊆ apply z (zfNat (i + 1)) ∧
      len (apply z (zfNat i)) < len (apply z (zfNat (i + 1))) := by
  obtain ⟨hp, hB⟩ := seq_apply hz (Nat.lt_of_succ_lt hi)
  obtain ⟨hp', hB'⟩ := seq_apply hz hi
  obtain ⟨hs, _, _, rfl, hk⟩ := h _ (zfNat_mem_omega i) _ (zfNat_mem_omega (i + 1)) rfl
    _ hB _ hB' hp hp'
  rw [dom_len hB, dom_len hB'] at hk
  exact ⟨hs, zfNat_mem_iff.mp hk⟩

private theorem Chain.le_len {i : ℕ} {z : ZFSet.{u}} (h : Chain ZFSet.omega rndBinSeqs z)
    (hz : z ∈ finSeqs rndBinSeqs) (hi : i < len z) : i ≤ len (apply z (zfNat i)) := by
  induction i with
  | zero => exact Nat.zero_le _
  | succ i ih => exact (ih (Nat.lt_of_succ_lt hi)).trans_lt (h.step hz hi).2

/-- Finitely many low sequences exist. -/
private theorem finite_low (m : ℕ) : {z | z ∈ finSeqs rndBinSeqs.{u} ∧
    Low ZFSet.omega rndBinSeqs (zfNat m) z}.Finite := by
  have h : {s | s ∈ ZFSet.sep (fun s ↦ dom s ⊆ zfNat m) rndBinSeqs.{u}}.Finite :=
    (finite_level m).subset fun s hs ↦ ZFSet.mem_sep.mp hs
  refine (finite_subsets (finite_prod (finite_nat (m + 1)) h)).subset fun z ⟨hz, hl⟩ p hp ↦ ?_
  obtain ⟨_, hn, hf⟩ := mem_finSeqs.mp hz
  obtain ⟨i, hi, s, hs, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
  have hiw := isOrdinal_omega.isTransitive _ hn hi
  obtain ⟨hi, hs'⟩ := hl i hiw s hs hp
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hiw
  exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr
    (Nat.lt_succ_of_le (zfNat_subset_iff.mp hi)), ZFSet.mem_sep.mpr ⟨hs, fun k hk ↦ hs' k hk⟩⟩

end Chains

section Model

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- One step in the construction of a generic chain for countably many nowhere dense trees. -/
private def Avoid (F j t s s' : ZFSet.{u}) : Prop :=
  s ⊆ s' ∧ (∃ k ∈ ZFSet.omega, dom s = k ∧ k ∈ dom s') ∧ ∀ r ∈ rndBinSeqs,
    (∃ k ∈ ZFSet.omega, dom s' = k ∧ dom r = k) → (∀ p ∈ s', p ∈ s ∨ p ∈ r) →
      ∀ T ∈ F, ∀ a ∈ t, ZFSet.pair T a ∈ j → ∃ r' ∈ rndBinSeqs, r' ⊆ r ∧ r' ∉ T

/-- A chain in the model such that every real containing infinitely many of the differences
of successive members avoids all the given trees. -/
private theorem exists_chain {F : ZFSet.{u}} (hF : F ∈ M) (hc : IsCountableIn M F)
    (hn : ∀ T ∈ F, IsNowhereDenseTree T) :
    ∃ S ∈ M, ZFSet.IsFunc ZFSet.omega rndBinSeqs S ∧
      (∀ i : ℕ, apply S (zfNat i) ⊆ apply S (zfNat (i + 1)) ∧
        len (apply S (zfNat i)) < len (apply S (zfNat (i + 1)))) ∧
      ∀ T ∈ F, ∃ t : ℕ, ∀ i > t, ∀ r ∈ rndBinSeqs, dom r = dom (apply S (zfNat (i + 1))) →
        (∀ p ∈ apply S (zfNat (i + 1)), p ∈ apply S (zfNat i) ∨ p ∈ r) →
          ∃ r' ∈ rndBinSeqs, r' ⊆ r ∧ r' ∉ T := by
  classical
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨j, hjM, hj⟩ := hc
  have hR : Definable3 M (Avoid F j) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 1 ⊆ ρ 2 ∧
        (∃ k ∈ ρ 3, dom (ρ 1) = k ∧ k ∈ dom (ρ 2)) ∧ ∀ r ∈ ρ 4,
        (∃ k ∈ ρ 3, dom (ρ 2) = k ∧ dom r = k) → (∀ p ∈ ρ 2, p ∈ ρ 1 ∨ p ∈ r) →
          ∀ T ∈ ρ 5, ∀ a ∈ ρ 0, ZFSet.pair T a ∈ ρ 6 → ∃ r' ∈ ρ 4, r' ⊆ r ∧ r' ∉ T) :=
      (PureDelta0.subset 1 2).and ((PureDelta0.bex 3 ((pureDelta0_dom_eq 2 0).and
        (PureDelta0.mem_dom 0 3))).and (PureDelta0.ball 4 ((PureDelta0.bex 4
          ((pureDelta0_dom_eq 4 0).and (pureDelta0_dom_eq 1 0))).imp ((PureDelta0.ball 3
            ((PureDelta0.mem 0 3).or (PureDelta0.mem 0 1))).imp (PureDelta0.ball 6
              (PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.bex 7
                ((PureDelta0.subset 0 3).and (PureDelta0.mem 0 2).not)))))))))
    refine (h.toDefinable3 [ZFSet.omega, rndBinSeqs, F, j] fun p hp ↦ ?_).of_iff
      fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl <;> assumption
  have he : (∅ : ZFSet.{u}) ∈ rndBinSeqs := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨S, hS, hSF, -, hs⟩ := exists_sequence_of_definable hB he hR (by
    intro t ht s hs
    obtain ⟨t, rfl⟩ := mem_omega_iff.mp ht
    obtain ⟨n, hdn⟩ := seq_dom hs
    obtain ⟨s₀, hs₀, hss, hd₀, -⟩ := extend_const_mem_rndBinSeqs hs empty_mem_zfNat_two (n + 1)
    have hfin : {T | T ∈ F ∧ ∃ a ∈ zfNat t, ZFSet.pair T a ∈ j}.Finite := by
      refine Set.Finite.of_injOn (f := fun T ↦ apply j T) (t := {a | a ∈ zfNat.{u} t})
        (fun T ⟨_, a, ha, h⟩ ↦ ?_) (fun T ⟨hT, a, ha, h⟩ T' ⟨hT', a', ha', h'⟩ he ↦ ?_)
        (finite_nat t)
      · change apply j T ∈ zfNat t
        rwa [apply_eq_of_mem (isFunction_of_isFunc hj.1) h]
      · change apply j T = apply j T' at he
        rw [apply_eq_of_mem (isFunction_of_isFunc hj.1) h,
          apply_eq_of_mem (isFunction_of_isFunc hj.1) h'] at he
        subst he
        exact hj.2 _ hT _ hT' _ (ZFSet.pair_mem_prod.mp (hj.1.1 h)).2 h h'
    obtain ⟨s', hs', h0, hb⟩ := exists_blocks (s := s) hs₀ hss
      ((finite_level.{u} n).toFinset.filter (fun q ↦ dom q = dom s) ×ˢ hfin.toFinset) (by
        intro z hz
        obtain ⟨h₁, h₂⟩ := Finset.mem_product.mp hz
        obtain ⟨h₁, hd⟩ := Finset.mem_filter.mp h₁
        exact ⟨((finite_level n).mem_toFinset.mp h₁).1, hd,
          hn _ (hfin.mem_toFinset.mp h₂).1⟩)
    have hd' := finSeqs_subset_dom_of_subset h0 (hd₀ (zfNat_mem_iff.mpr n.lt_succ_self))
    refine ⟨s', hs', fun _ h ↦ h0 (hss h), ⟨_, zfNat_mem_omega n, hdn, hd'⟩,
      fun r hr ⟨k, _, hk, hk'⟩ hp T hT a ha hTa ↦ ?_⟩
    have hsub : zfNat n ⊆ dom r := by
      rw [hk', ← hk, ← hdn]
      exact finSeqs_subset_dom_of_subset fun _ h ↦ h0 (hss h)
    obtain ⟨q, hq, hqr, hdq⟩ := cut (seq_isFunc hr) hsub
    exact hb (q, T) (Finset.mem_product.mpr ⟨Finset.mem_filter.mpr
      ⟨(finite_level n).mem_toFinset.mpr ⟨hq, hdq.subset⟩, hdq.trans hdn.symm⟩,
        hfin.mem_toFinset.mpr ⟨hT, a, ha, hTa⟩⟩) r hr hqr hp)
  have hSB (i : ℕ) : apply S (zfNat i) ∈ rndBinSeqs := apply_mem_codomain hSF (zfNat_mem_omega i)
  refine ⟨S, hS, hSF, fun i ↦ ?_, fun T hT ↦ ?_⟩
  · obtain ⟨h, ⟨_, _, rfl, hk⟩, -⟩ := hs _ (zfNat_mem_omega i)
    refine ⟨h, ?_⟩
    change _ ∈ dom (apply S (zfNat (i + 1))) at hk
    rw [dom_len (hSB i), dom_len (hSB (i + 1))] at hk
    exact zfNat_mem_iff.mp hk
  obtain ⟨t, ht⟩ := mem_omega_iff.mp (apply_mem_codomain hj.1 hT)
  refine ⟨t, fun i hi r hr hd hp ↦ ?_⟩
  refine (hs _ (zfNat_mem_omega i)).2.2 r hr ⟨_, ?_, rfl, hd⟩ hp T hT _ (zfNat_mem_iff.mpr hi)
    (ht ▸ pair_apply_mem (isFunction_of_isFunc hj.1) ((dom_eq_of_isFunc hj.1).symm ▸ hT))
  exact (dom_len (hSB (i + 1))) ▸ zfNat_mem_omega _

/-- A ground model P-point which still generates an ultrafilter has a member with infinitely many
long gaps, measured by a function in the extension. -/
private theorem exists_gaps {N : Set ZFSet.{u}} [TransitiveModel N] {U f : ZFSet.{u}}
    (hU : IsPPointIn M U) (hg : PPointLimit.Generates N U) (hf : f ∈ omegaFunsIn N) :
    ∃ b ∈ U, ∀ K : ℕ, ∃ n m c : ℕ, K ≤ n ∧ n ≤ c ∧ n < m ∧ zfNat n ∈ b ∧ zfNat m ∈ b ∧
      (∀ k, n < k → k < m → zfNat.{u} k ∉ b) ∧ apply f (zfNat c) ∈ zfNat m := by
  classical
  obtain ⟨A, hA, hcol⟩ := MillerReapingIn.alternating hf
  have hfF := (mem_omegaFunsIn.mp hf).2
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨b, hb, hh⟩ := hg A ((mem_powersetIn hw).mp hA).1 ((mem_powersetIn hw).mp hA).2
  have hinf := hU.infinite hb
  have hmono : StrictMono (rndIterNat f) := fun _ _ h ↦ rndIterNat_strictMono hfF h
  have hpar : ∃ e, e < 2 ∧ ∀ i j : ℕ, zfNat.{u} j ∈ b → rndIterNat f i ≤ j →
      j < rndIterNat f (i + 1) → i % 2 = e := by
    rcases hh with h | h
    · exact ⟨0, two_pos, fun i j hj h₁ h₂ ↦ (hcol i j h₁ h₂).mp (h hj)⟩
    refine ⟨1, one_lt_two, fun i j hj h₁ h₂ ↦ ?_⟩
    have hne : i % 2 ≠ 0 := fun he ↦ ZFSet.notMem_empty (zfNat.{u} j)
      (h ▸ ZFSet.mem_inter.mpr ⟨hj, (hcol i j h₁ h₂).mpr he⟩)
    omega
  obtain ⟨e, he2, he⟩ := hpar
  have next (K : ℕ) : ∃ a : ℕ, K < a ∧ zfNat.{u} a ∈ b := by
    obtain ⟨a, ha, hKa⟩ := hinf.2 _ (zfNat_mem_omega K)
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (hinf.1 ha)
    exact ⟨a, zfNat_mem_iff.mp hKa, ha⟩
  refine ⟨b, hb, fun K ↦ ?_⟩
  obtain ⟨a, hKa, hab⟩ := next K
  obtain ⟨i, hai, hie⟩ : ∃ i, a < i ∧ i % 2 ≠ e := by
    by_cases h : (a + 1) % 2 = e
    · exact ⟨a + 2, by omega, by omega⟩
    exact ⟨a + 1, by omega, h⟩
  have hri := hmono.id_le i
  change i ≤ rndIterNat f i at hri
  let n := Nat.findGreatest (fun k ↦ zfNat.{u} k ∈ b) (rndIterNat f i - 1)
  have hnb : zfNat.{u} n ∈ b :=
    Nat.findGreatest_spec (P := fun k ↦ zfNat.{u} k ∈ b) (show a ≤ rndIterNat f i - 1 by omega) hab
  have han : a ≤ n :=
    Nat.le_findGreatest (P := fun k ↦ zfNat.{u} k ∈ b) (show a ≤ rndIterNat f i - 1 by omega) hab
  have hnr : n ≤ rndIterNat f i - 1 := Nat.findGreatest_le _
  have hex : ∃ m, rndIterNat f i ≤ m ∧ zfNat.{u} m ∈ b := by
    obtain ⟨m, h, hm⟩ := next (rndIterNat f i)
    exact ⟨m, h.le, hm⟩
  obtain ⟨hm, hmb⟩ := Nat.find_spec hex
  have hm' : rndIterNat f (i + 1) ≤ Nat.find hex := by
    by_contra h
    exact hie (he i _ hmb hm (not_le.mp h))
  obtain ⟨y, hy, hys⟩ := rndIterNat_step hfF i
  refine ⟨n, Nat.find hex, rndIterNat f i, by omega, by omega, by omega, hnb, hmb,
    fun k hnk hkm hkb ↦ ?_, ?_⟩
  · by_cases hk : rndIterNat f i ≤ k
    · exact Nat.find_min hex hkm ⟨hk, hkb⟩
    have : k ≤ n := Nat.le_findGreatest (P := fun k ↦ zfNat.{u} k ∈ b) (by omega) hkb
    omega
  · rw [hy]
    exact zfNat_mem_iff.mpr (by omega)

end Model

/-! ### Guessing the chain in the ground model -/

section Guess

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem nat_apply {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn M) (n : ℕ) :
    ∃ m : ℕ, apply f (zfNat n) = zfNat m ∧ ZFSet.pair (zfNat n) (zfNat m) ∈ f := by
  have hF := (mem_omegaFunsIn.mp hf).2
  obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hF (zfNat_mem_omega n))
  exact ⟨m, hm, hm ▸ pair_apply_mem (isFunction_of_isFunc hF)
    ((dom_eq_of_isFunc hF).symm ▸ zfNat_mem_omega n)⟩

/-- The function giving the next member of an infinite set of natural numbers. -/
private theorem exists_next {b : ZFSet.{u}} (hb : b ∈ M) (hinf : IsInfiniteSubOmega b) :
    ∃ e ∈ omegaFunsIn M, ∀ n m : ℕ, apply e (zfNat n) = zfNat m →
      zfNat m ∈ b ∧ n < m ∧ ∀ k : ℕ, zfNat k ∈ b → n < k → m ≤ k := by
  classical
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hd : Definable2 M (fun n m ↦ m ∈ b ∧ n ∈ m ∧ ∀ k ∈ b, n ∈ k → k ∉ m) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 1 ∈ ρ 2 ∧ ρ 0 ∈ ρ 1 ∧
        ∀ k ∈ ρ 2, ρ 0 ∈ k → k ∉ ρ 1) :=
      (PureDelta0.mem 1 2).and ((PureDelta0.mem 0 1).and (PureDelta0.ball 2
        ((PureDelta0.mem 1 0).imp (PureDelta0.mem 0 2).not)))
    refine (h.toDefinable2 [b] fun p hp ↦ ?_).of_iff fun _ _ ↦ Iff.rfl
    exact (List.mem_singleton.mp hp) ▸ hb
  obtain ⟨e, he, heF, hs⟩ := exists_selector_of_definable hw hw hd (by
    intro n hn
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hex : ∃ m : ℕ, zfNat.{u} m ∈ b ∧ n < m := by
      obtain ⟨m, hm, hnm⟩ := hinf.2 _ hn
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hinf.1 hm)
      exact ⟨m, hm, zfNat_mem_iff.mp hnm⟩
    obtain ⟨hm, hnm⟩ := Nat.find_spec hex
    refine ⟨_, zfNat_mem_omega (Nat.find hex), hm, zfNat_mem_iff.mpr hnm, fun k hk hnk hkm ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hinf.1 hk)
    exact Nat.find_min hex (zfNat_mem_iff.mp hkm) ⟨hk, zfNat_mem_iff.mp hnk⟩)
  refine ⟨e, mem_omegaFunsIn.mpr ⟨he, heF⟩, fun n m hm ↦ ?_⟩
  obtain ⟨h₁, h₂, h₃⟩ := hs _ (zfNat_mem_omega n)
  rw [hm] at h₁ h₂ h₃
  exact ⟨h₁, zfNat_mem_iff.mp h₂, fun k hk hnk ↦ not_lt.mp fun hkm ↦
    h₃ _ hk (zfNat_mem_iff.mpr hnk) (zfNat_mem_iff.mpr hkm)⟩

/-- A function in the model bounds the codes of the low sequences. -/
private theorem exists_bound {e κ : ZFSet.{u}} (he : e ∈ omegaFunsIn M) (hκ : κ ∈ M)
    (hκF : ZFSet.IsFunc (finSeqs rndBinSeqs) ZFSet.omega κ) :
    ∃ f ∈ omegaFunsIn M, ∀ n ∈ ZFSet.omega, ∀ z ∈ finSeqs rndBinSeqs,
      Low ZFSet.omega rndBinSeqs (apply e n) z → apply κ z ∈ apply f n := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hK : finSeqs rndBinSeqs.{u} ∈ M := finSeqs_mem_of_mem hB
  have heM := (mem_omegaFunsIn.mp he).1
  have hd : Definable2 M (fun n b ↦ ∀ z ∈ finSeqs rndBinSeqs, ∀ m ∈ ZFSet.omega,
      ZFSet.pair n m ∈ e → Low ZFSet.omega rndBinSeqs m z → ∀ a ∈ ZFSet.omega,
        ZFSet.pair z a ∈ κ → a ∈ b) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ z ∈ ρ 5, ∀ m ∈ ρ 2,
        ZFSet.pair (ρ 0) m ∈ ρ 4 → Low (ρ 2) (ρ 3) m z → ∀ a ∈ ρ 2,
          ZFSet.pair z a ∈ ρ 6 → a ∈ ρ 1) :=
      PureDelta0.ball 5 (PureDelta0.ball 3 ((PureDelta0.pair_mem 2 0 6).imp
        ((low_def 4 5 0 1).imp (PureDelta0.ball 4 ((PureDelta0.pair_mem 2 0 9).imp
          (PureDelta0.mem 0 4))))))
    refine (h.toDefinable2 [ZFSet.omega, rndBinSeqs, e, finSeqs rndBinSeqs, κ]
      fun p hp ↦ ?_).of_iff fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨f, hf, hfF, hs⟩ := exists_selector_of_definable hw hw hd (by
    intro n hn
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨m, hm, hp⟩ := nat_apply he n
    obtain ⟨b, hb⟩ := exists_code_bound hκF (finite_low.{u} m)
    refine ⟨_, zfNat_mem_omega b, fun z hz m' _ hm' hl a _ ha ↦ hb z ⟨hz, ?_⟩ a ha⟩
    rwa [(isFunction_of_isFunc (mem_omegaFunsIn.mp he).2).2 _ _ _ hp hm'])
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hf, hfF⟩, fun n hn z hz hl ↦ ?_⟩
  have heF := (mem_omegaFunsIn.mp he).2
  exact hs n hn z hz _ (apply_mem_codomain heF hn)
    (pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ hn)) hl _
      (apply_mem_codomain hκF hz)
      (pair_apply_mem (isFunction_of_isFunc hκF) ((dom_eq_of_isFunc hκF).symm ▸ hz))

/-- For each `n` the model has a binary sequence of length `e n` which hits every rich low chain
whose code is in the small set `A n`. -/
private theorem exists_guess {e κ V A : ZFSet.{u}} {v : ℕ → ℕ} (he : e ∈ omegaFunsIn M)
    (hκ : κ ∈ M) (hκI : IsInjection (finSeqs rndBinSeqs) ZFSet.omega κ)
    (hV : V ∈ omegaFunsIn M) (hv : ∀ n, apply V (zfNat n) = zfNat (v n)) (hmono : StrictMono v)
    (hadd : ∀ n, n + v n ≤ v (n + 1)) (hA : A ∈ M)
    (hAF : ZFSet.IsFunc ZFSet.omega (powersetIn M ZFSet.omega) A)
    (hAV : ∀ n ∈ ZFSet.omega, HasInjectionIn M (apply A n) (apply V n)) :
    ∃ x ∈ M, ZFSet.IsFunc ZFSet.omega rndBinSeqs x ∧ ∀ n ∈ ZFSet.omega,
      dom (apply x n) = apply e n ∧ ∀ z ∈ finSeqs rndBinSeqs, apply κ z ∈ apply A n →
        Low ZFSet.omega rndBinSeqs (apply e n) z → Chain ZFSet.omega rndBinSeqs z →
          Rich ZFSet.omega rndBinSeqs V n z → Hit ZFSet.omega rndBinSeqs n (apply x n) z := by
  classical
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hK : finSeqs rndBinSeqs.{u} ∈ M := finSeqs_mem_of_mem hB
  have hP : powersetIn M ZFSet.omega.{u} ∈ M := powersetIn_mem hw
  have heM := (mem_omegaFunsIn.mp he).1
  have heF := (mem_omegaFunsIn.mp he).2
  have hVM := (mem_omegaFunsIn.mp hV).1
  have hd : Definable2 M (fun n x ↦ ∃ m ∈ ZFSet.omega, ZFSet.pair n m ∈ e ∧ dom x = m ∧
      ∀ y ∈ powersetIn M ZFSet.omega, ZFSet.pair n y ∈ A → ∀ z ∈ finSeqs rndBinSeqs, ∀ a ∈ y,
        ZFSet.pair z a ∈ κ → Low ZFSet.omega rndBinSeqs m z → Chain ZFSet.omega rndBinSeqs z →
          Rich ZFSet.omega rndBinSeqs V n z → Hit ZFSet.omega rndBinSeqs n x z) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ m ∈ ρ 2, ZFSet.pair (ρ 0) m ∈ ρ 5 ∧
        dom (ρ 1) = m ∧ ∀ y ∈ ρ 7, ZFSet.pair (ρ 0) y ∈ ρ 6 → ∀ z ∈ ρ 8, ∀ a ∈ y,
          ZFSet.pair z a ∈ ρ 9 → Low (ρ 2) (ρ 3) m z → Chain (ρ 2) (ρ 3) z →
            Rich (ρ 2) (ρ 3) (ρ 4) (ρ 0) z → Hit (ρ 2) (ρ 3) (ρ 0) (ρ 1) z) :=
      PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 6).and ((pureDelta0_dom_eq 2 0).and
        (PureDelta0.ball 8 ((PureDelta0.pair_mem 2 0 8).imp (PureDelta0.ball 10
          (PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 13).imp ((low_def 6 7 3 1).imp
            ((chain_def 6 7 1).imp ((rich_def 6 7 8 4 1).imp (hit_def 6 7 4 5 1)))))))))))
    refine (h.toDefinable2 [ZFSet.omega, rndBinSeqs, V, e, A, powersetIn M ZFSet.omega,
      finSeqs rndBinSeqs, κ] fun p hp ↦ ?_).of_iff fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨x, hx, hxF, hs⟩ := exists_selector_of_definable hw hB hd (by
    intro n hn
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨m, -, hm⟩ := nat_apply he n
    obtain ⟨i, -, hi⟩ := hAV _ hn
    rw [hv n] at hi
    let F := (finite_low.{u} m).toFinset.filter fun z ↦ (∃ a ∈ apply A (zfNat n),
      ZFSet.pair z a ∈ κ) ∧ Chain ZFSet.omega rndBinSeqs z ∧
        Rich ZFSet.omega rndBinSeqs V (zfNat n) z
    have hF {z : ZFSet.{u}} (hz : z ∈ F) : z ∈ finSeqs rndBinSeqs ∧
        Low ZFSet.omega rndBinSeqs (zfNat m) z ∧ (∃ a ∈ apply A (zfNat n),
          ZFSet.pair z a ∈ κ) ∧ Chain ZFSet.omega rndBinSeqs z ∧
            Rich ZFSet.omega rndBinSeqs V (zfNat n) z := by
      obtain ⟨h₁, h₂⟩ := Finset.mem_filter.mp hz
      obtain ⟨h₁, h₃⟩ := (finite_low m).mem_toFinset.mp h₁
      exact ⟨h₁, h₃, h₂⟩
    have hcard : F.card ≤ v n := by
      have hc (z : F) : ∃ j : Fin (v n), ∃ a ∈ apply A (zfNat n), ZFSet.pair z.val a ∈ κ ∧
          ZFSet.pair a (zfNat j.val) ∈ i := by
        obtain ⟨-, -, ⟨a, ha, hza⟩, -⟩ := hF z.property
        obtain ⟨c, hc, -⟩ := hi.1.2 a ha
        obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp (ZFSet.pair_mem_prod.mp (hi.1.1 hc)).2
        exact ⟨⟨j, hj⟩, a, ha, hza, hc⟩
      choose c a ha hza hc using hc
      have hinj : Function.Injective c := fun y z hyz ↦ by
        have hac := hi.2 _ (ha y) _ (ha z) _ (zfNat_mem_iff.mpr (c y).isLt) (hc y) (hyz ▸ hc z)
        exact Subtype.ext (hκI.2 _ (hF y.property).1 _ (hF z.property).1 _
          (ZFSet.pair_mem_prod.mp (hκI.1.1 (hza y))).2 (hza y) (hac ▸ hza z))
      simpa using Fintype.card_le_of_injective c hinj
    have hrich (z : ZFSet.{u}) : ∃ k : ℕ, z ∈ F → k + F.card < len z ∧ n ≤ k := by
      by_cases hz : z ∈ F
      swap
      · exact ⟨0, fun h ↦ (hz h).elim⟩
      obtain ⟨hzK, -, -, -, c, hc, hnc, _, -, rfl, t, -, ht, s, -, hts⟩ := hF hz
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      have hnc := zfNat_subset_iff.mp hnc
      have htv : zfNat (v (c + 1)) = t := (hv (c + 1)).symm.trans
        (apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hV).2) ht)
      have hlen : v (c + 1) < len z := by
        have h : t ∈ dom z := mem_dom.mpr ⟨s, hts⟩
        rw [dom_len hzK, ← htv] at h
        exact zfNat_mem_iff.mp h
      have h₁ := hadd c
      have h₂ := hmono.monotone hnc
      exact ⟨v (c + 1) - F.card, fun _ ↦ ⟨by omega, by omega⟩⟩
    choose k hk using hrich
    obtain ⟨x, hx, hdx, hhit⟩ := exists_hit len (fun z i ↦ apply z (zfNat i))
      (fun z i ↦ len (apply z (zfNat i))) m F
      (fun z hz i hi ↦ ⟨(seq_apply (hF hz).1 hi).2, dom_len (seq_apply (hF hz).1 hi).2,
        (hF hz).2.1.le (hF hz).1 hi⟩)
      (fun z hz i hi ↦ ((hF hz).2.2.2.1.step (hF hz).1 hi).1) n k
      (fun z hz ↦ ⟨(hk z hz).1, (hk z hz).2.trans
        ((hF hz).2.2.2.1.le_len (hF hz).1 (by have := (hk z hz).1; omega))⟩)
    refine ⟨x, hx, _, zfNat_mem_omega m, hm, hdx, fun y _ hy z hz a ha hza hl hch hr ↦ ?_⟩
    have hyA := apply_eq_of_mem (isFunction_of_isFunc hAF) hy
    have hzF : z ∈ F := Finset.mem_filter.mpr
      ⟨(finite_low m).mem_toFinset.mpr ⟨hz, hl⟩, ⟨a, hyA.symm ▸ ha, hza⟩, hch, hr⟩
    obtain ⟨i, hi, hni, hp⟩ := hhit z hzF
    obtain ⟨h₁, h₂⟩ := seq_apply hz (Nat.lt_of_succ_lt hi)
    obtain ⟨h₃, h₄⟩ := seq_apply hz hi
    refine ⟨_, zfNat_mem_omega i, _, zfNat_mem_omega (i + 1), rfl, _, h₂, _, h₄, h₁, h₃,
      fun j hj ↦ ?_, hp⟩
    rw [dom_len h₂]
    exact zfNat_subset_iff.mpr hni hj)
  refine ⟨x, hx, hxF, fun n hn ↦ ?_⟩
  obtain ⟨m, _, hm, hdx, h⟩ := hs n hn
  have hem := apply_eq_of_mem (isFunction_of_isFunc heF) hm
  refine ⟨hdx.trans hem.symm, fun z hz hza hl hc hr ↦ ?_⟩
  exact h _ (apply_mem_codomain hAF hn) (pair_apply_mem (isFunction_of_isFunc hAF)
    ((dom_eq_of_isFunc hAF).symm ▸ hn)) z hz _ hza
      (pair_apply_mem (isFunction_of_isFunc hκI.1) ((dom_eq_of_isFunc hκI.1).symm ▸ hz))
        (hem ▸ hl) hc hr

/-- Glue the guesses on the disjoint intervals between successive members of `b`. -/
private theorem exists_real {b e x : ZFSet.{u}} (hb : b ∈ M) (hbw : b ⊆ ZFSet.omega)
    (he : e ∈ omegaFunsIn M) (hnext : ∀ n m : ℕ, apply e (zfNat n) = zfNat m →
      zfNat m ∈ b ∧ n < m ∧ ∀ k : ℕ, zfNat k ∈ b → n < k → m ≤ k)
    (hx : x ∈ M) (hxF : ZFSet.IsFunc ZFSet.omega rndBinSeqs x)
    (hxe : ∀ n ∈ ZFSet.omega, dom (apply x n) = apply e n) :
    ∃ r ∈ cantorRealsIn M, ∀ n m j : ℕ, zfNat n ∈ b → apply e (zfNat n) = zfNat m →
      n ≤ j → j < m → ∀ a, ZFSet.pair (zfNat j) a ∈ apply x (zfNat n) →
        ZFSet.pair (zfNat j) a ∈ r := by
  classical
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have heM := (mem_omegaFunsIn.mp he).1
  have heF := (mem_omegaFunsIn.mp he).2
  have hd : Definable2 M (fun j a ↦ ∀ n ∈ b, n ⊆ j → ∀ m ∈ ZFSet.omega, ZFSet.pair n m ∈ e →
      j ∈ m → ∀ s ∈ rndBinSeqs, ZFSet.pair n s ∈ x → ZFSet.pair j a ∈ s) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ n ∈ ρ 2, n ⊆ ρ 0 → ∀ m ∈ ρ 3,
        ZFSet.pair n m ∈ ρ 4 → ρ 0 ∈ m → ∀ s ∈ ρ 5, ZFSet.pair n s ∈ ρ 6 →
          ZFSet.pair (ρ 0) (ρ 1) ∈ s) :=
      PureDelta0.ball 2 ((PureDelta0.subset 0 1).imp (PureDelta0.ball 4
        ((PureDelta0.pair_mem 1 0 6).imp ((PureDelta0.mem 2 0).imp (PureDelta0.ball 7
          ((PureDelta0.pair_mem 2 0 9).imp (PureDelta0.pair_mem 3 4 0)))))))
    refine (h.toDefinable2 [b, ZFSet.omega, e, rndBinSeqs, x] fun p hp ↦ ?_).of_iff
      fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨r, hr, hrF, hs⟩ := exists_selector_of_definable hw (trans hw (zfNat_mem_omega 2)) hd (by
    intro j hj
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    by_cases h : ∃ n m : ℕ, zfNat.{u} n ∈ b ∧ apply e (zfNat n) = zfNat m ∧ n ≤ j ∧ j < m
    · obtain ⟨n, m, hn, hm, hnj, hjm⟩ := h
      have hnw := zfNat_mem_omega.{u} n
      have hjd : zfNat j ∈ dom (apply x (zfNat n)) := by
        rw [hxe _ hnw, hm]
        exact zfNat_mem_iff.mpr hjm
      obtain ⟨a, ha⟩ := mem_dom.mp hjd
      refine ⟨a, (ZFSet.pair_mem_prod.mp ((seq_isFunc (apply_mem_codomain hxF hnw)).1 ha)).2,
        fun n' hn' hnj' m' _ hm' hjm' s _ hns ↦ ?_⟩
      obtain ⟨n', rfl⟩ := mem_omega_iff.mp (hbw hn')
      obtain ⟨m'', hm'', hp⟩ := nat_apply he n'
      obtain rfl := (isFunction_of_isFunc heF).2 _ _ _ hp hm'
      have hnj' := zfNat_subset_iff.mp hnj'
      have hjm' := zfNat_mem_iff.mp hjm'
      have hnn : n' = n := by
        rcases lt_trichotomy n' n with h | h | h
        · have := (hnext _ _ hm'').2.2 n hn h
          omega
        · exact h
        · have := (hnext _ _ hm).2.2 n' hn' h
          omega
      subst hnn
      rwa [← apply_eq_of_mem (isFunction_of_isFunc hxF) hns]
    refine ⟨∅, empty_mem_zfNat_two, fun n hn hnj m _ hm hjm ↦ (h ?_).elim⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hbw hn)
    obtain ⟨m', hm', hp⟩ := nat_apply he n
    obtain rfl := (isFunction_of_isFunc heF).2 _ _ _ hp hm
    exact ⟨n, m', hn, hm', zfNat_subset_iff.mp hnj, zfNat_mem_iff.mp hjm⟩)
  refine ⟨r, mem_cantorRealsIn.mpr ⟨hr, hrF⟩, fun n m j hn hm hnj hjm a ha ↦ ?_⟩
  have hnw := zfNat_mem_omega.{u} n
  have hjw := zfNat_mem_omega.{u} j
  have h := hs _ hjw _ hn (zfNat_subset_iff.mpr hnj) _ (zfNat_mem_omega m)
    (hm ▸ pair_apply_mem (isFunction_of_isFunc heF) ((dom_eq_of_isFunc heF).symm ▸ hnw))
    (zfNat_mem_iff.mpr hjm) _ (apply_mem_codomain hxF hnw)
    (pair_apply_mem (isFunction_of_isFunc hxF) ((dom_eq_of_isFunc hxF).symm ▸ hnw))
  rw [seq_unique (apply_mem_codomain hxF hnw) ha h]
  exact pair_apply_mem (isFunction_of_isFunc hrF) ((dom_eq_of_isFunc hrF).symm ▸ hjw)

/-- The initial part of a chain consisting of its low members, coded by a natural number. -/
private theorem exists_codes {e κ S : ZFSet.{u}} (he : e ∈ omegaFunsIn M) (hκ : κ ∈ M)
    (hκF : ZFSet.IsFunc (finSeqs rndBinSeqs) ZFSet.omega κ) (hS : S ∈ M)
    (hSF : ZFSet.IsFunc ZFSet.omega rndBinSeqs S)
    (hlen : StrictMono fun i : ℕ ↦ len (apply S (zfNat i))) :
    ∃ g ∈ omegaFunsIn M, ∀ n m : ℕ, apply e (zfNat n) = zfNat m →
      ∃ z ∈ finSeqs rndBinSeqs, apply κ z = apply g (zfNat n) ∧ z ⊆ S ∧
        Low ZFSet.omega rndBinSeqs (zfNat m) z ∧ ∀ i : ℕ, len (apply S (zfNat i)) ≤ m →
          ZFSet.pair (zfNat i) (apply S (zfNat i)) ∈ z := by
  classical
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hK : finSeqs rndBinSeqs.{u} ∈ M := finSeqs_mem_of_mem hB
  have heM := (mem_omegaFunsIn.mp he).1
  have heF := (mem_omegaFunsIn.mp he).2
  have hSB (i : ℕ) : apply S (zfNat i) ∈ rndBinSeqs := apply_mem_codomain hSF (zfNat_mem_omega i)
  have hSp (i : ℕ) : ZFSet.pair (zfNat i) (apply S (zfNat i)) ∈ S :=
    pair_apply_mem (isFunction_of_isFunc hSF) ((dom_eq_of_isFunc hSF).symm ▸ zfNat_mem_omega i)
  have hd : Definable2 M (fun n a ↦ ∃ z ∈ finSeqs rndBinSeqs, ZFSet.pair z a ∈ κ ∧ z ⊆ S ∧
      ∃ m ∈ ZFSet.omega, ZFSet.pair n m ∈ e ∧ Low ZFSet.omega rndBinSeqs m z ∧
        ∀ i ∈ ZFSet.omega, ∀ s ∈ rndBinSeqs, ZFSet.pair i s ∈ S → (∀ k ∈ dom s, k ∈ m) →
          ZFSet.pair i s ∈ z) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ z ∈ ρ 5, ZFSet.pair z (ρ 1) ∈ ρ 6 ∧ z ⊆ ρ 7 ∧
        ∃ m ∈ ρ 2, ZFSet.pair (ρ 0) m ∈ ρ 4 ∧ Low (ρ 2) (ρ 3) m z ∧
          ∀ i ∈ ρ 2, ∀ s ∈ ρ 3, ZFSet.pair i s ∈ ρ 7 → (∀ k ∈ dom s, k ∈ m) →
            ZFSet.pair i s ∈ z) :=
      PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 7).and ((PureDelta0.subset 0 8).and
        (PureDelta0.bex 3 ((PureDelta0.pair_mem 2 0 6).and ((low_def 4 5 0 1).and
          (PureDelta0.ball 4 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 11).imp
            ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 3)).imp
              (PureDelta0.pair_mem 1 0 3))))))))))
    refine (h.toDefinable2 [ZFSet.omega, rndBinSeqs, e, finSeqs rndBinSeqs, κ, S]
      fun p hp ↦ ?_).of_iff fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨g, hg, hgF, hs⟩ := exists_selector_of_definable hw hw hd (by
    intro n hn
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨m, -, hm⟩ := nat_apply he n
    have hex : ∃ i, m < len (apply S (zfNat i)) := ⟨m + 1, hlen.id_le (m + 1)⟩
    let l := Nat.find hex
    have hl (i : ℕ) : i < l ↔ len (apply S (zfNat i)) ≤ m := by
      refine ⟨fun h ↦ not_lt.mp (Nat.find_min hex h), fun h ↦ not_le.mp fun hli ↦ ?_⟩
      have h₁ := hlen.monotone hli
      have h₂ := Nat.find_spec hex
      change len (apply S (zfNat l)) ≤ len (apply S (zfNat i)) at h₁
      change m < len (apply S (zfNat l)) at h₂
      omega
    have hzF : ZFSet.IsFunc (zfNat l) rndBinSeqs (restrict S (zfNat l)) := by
      refine ⟨fun p hp ↦ ?_, fun k hk ↦ ?_⟩
      · obtain ⟨hp, k, hk, s, rfl⟩ := mem_restrict.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hk, (ZFSet.pair_mem_prod.mp (hSF.1 hp)).2⟩
      obtain ⟨s, hs, hu⟩ := hSF.2 k (isOrdinal_omega.isTransitive _ (zfNat_mem_omega l) hk)
      exact ⟨s, mem_restrict.mpr ⟨hs, k, hk, s, rfl⟩, fun y hy ↦ hu y (mem_restrict.mp hy).1⟩
    have hz : restrict S (zfNat l) ∈ finSeqs rndBinSeqs :=
      mem_finSeqs.mpr ⟨_, zfNat_mem_omega l, hzF⟩
    refine ⟨_, apply_mem_codomain hκF hz, _, hz, pair_apply_mem (isFunction_of_isFunc hκF)
      ((dom_eq_of_isFunc hκF).symm ▸ hz), fun _ h ↦ (mem_restrict.mp h).1, _, zfNat_mem_omega m,
        hm, fun i _ s hs hp ↦ ?_, fun i hi s hs hp hk ↦ ?_⟩
    · obtain ⟨hp, k, hk, t, heq⟩ := mem_restrict.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp hk
      have h := (hl i).mp hi
      have hsa := apply_eq_of_mem (isFunction_of_isFunc hSF) hp
      refine ⟨zfNat_subset_iff.mpr ((hlen.id_le i).trans h), fun k hk ↦ ?_⟩
      rw [dom_len hs, ← hsa] at hk
      exact zfNat_subset_iff.mpr h hk
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    have hsa := apply_eq_of_mem (isFunction_of_isFunc hSF) hp
    refine mem_restrict.mpr ⟨hp, _, zfNat_mem_iff.mpr ((hl i).mpr ?_), s, rfl⟩
    rw [dom_len hs] at hk
    rw [hsa]
    exact zfNat_subset_iff.mp fun _ h ↦ hk _ h)
  refine ⟨g, mem_omegaFunsIn.mpr ⟨hg, hgF⟩, fun n m hm ↦ ?_⟩
  obtain ⟨z, hz, hzg, hzS, m', _, hm', hl, hall⟩ := hs _ (zfNat_mem_omega n)
  have hmm : zfNat m = m' := hm.symm.trans (apply_eq_of_mem (isFunction_of_isFunc heF) hm')
  subst hmm
  refine ⟨z, hz, apply_eq_of_mem (isFunction_of_isFunc hκF) hzg, hzS, hl, fun i hi ↦ ?_⟩
  refine hall _ (zfNat_mem_omega i) _ (hSB i) (hSp i) fun k hk ↦ ?_
  rw [dom_len (hSB i)] at hk
  exact zfNat_subset_iff.mpr hi hk

/-- The length of the member of a chain with index `V (c + 1)`, as a function of `c`. -/
private theorem exists_lengths {V S : ZFSet.{u}} {v : ℕ → ℕ} (hV : V ∈ omegaFunsIn M)
    (hv : ∀ n, apply V (zfNat n) = zfNat (v n)) (hS : S ∈ M)
    (hSF : ZFSet.IsFunc ZFSet.omega rndBinSeqs S) :
    ∃ f ∈ omegaFunsIn M, ∀ c : ℕ,
      apply f (zfNat c) = zfNat (len (apply S (zfNat (v (c + 1))))) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hVM := (mem_omegaFunsIn.mp hV).1
  have hVF := (mem_omegaFunsIn.mp hV).2
  have hd : Definable2 M (fun c k ↦ ∃ c' ∈ ZFSet.omega, c' = insert c c ∧ ∃ t ∈ ZFSet.omega,
      ZFSet.pair c' t ∈ V ∧ ∃ s ∈ rndBinSeqs, ZFSet.pair t s ∈ S ∧ dom s = k) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ c' ∈ ρ 2, c' = insert (ρ 0) (ρ 0) ∧
        ∃ t ∈ ρ 2, ZFSet.pair c' t ∈ ρ 4 ∧ ∃ s ∈ ρ 3, ZFSet.pair t s ∈ ρ 5 ∧ dom s = ρ 1) :=
      PureDelta0.bex 2 ((PureDelta0.isSucc 1 0).and (PureDelta0.bex 3
        ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 8).and
          (pureDelta0_dom_eq 0 4))))))
    refine (h.toDefinable2 [ZFSet.omega, rndBinSeqs, V, S] fun p hp ↦ ?_).of_iff
      fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl <;> assumption
  have hSB (i : ℕ) : apply S (zfNat i) ∈ rndBinSeqs := apply_mem_codomain hSF (zfNat_mem_omega i)
  obtain ⟨f, hf, hfF, hs⟩ := exists_selector_of_definable hw hw hd (by
    intro c hc
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    refine ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega (c + 1), rfl, _, zfNat_mem_omega (v (c + 1)),
      ?_, _, hSB _, pair_apply_mem (isFunction_of_isFunc hSF)
        ((dom_eq_of_isFunc hSF).symm ▸ zfNat_mem_omega _), dom_len (hSB _)⟩
    exact hv (c + 1) ▸ pair_apply_mem (isFunction_of_isFunc hVF)
      ((dom_eq_of_isFunc hVF).symm ▸ zfNat_mem_omega _))
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hf, hfF⟩, fun c ↦ ?_⟩
  obtain ⟨_, -, rfl, t, -, ht, s, -, hts, hd⟩ := hs _ (zfNat_mem_omega c)
  have htv : zfNat (v (c + 1)) = t :=
    (hv (c + 1)).symm.trans (apply_eq_of_mem (isFunction_of_isFunc hVF) ht)
  rw [← hd, ← apply_eq_of_mem (isFunction_of_isFunc hSF) hts, ← htv]
  exact dom_len (hSB _)

end Guess

end MillerUniformity

open MillerUniformity in
/-- Over a model of CH, the reals of the ground model form a nonmeagre set of size `ℵ₁` in every
extension by the countable support iteration of Miller forcing of length `ω₂`. So the least size
of a nonmeagre set of reals is `ℵ₁` there. -/
theorem miller_meagreUniformityEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (millerIterPoset M) G) :
    MeagreUniformityEqAleph1In (M.extend (millerIterPoset M) hG).carrier := by
  have hsub := subset_genericExtension (millerIterPoset M) hG.one_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hX : cantorRealsIn M.carrier ∈ M.carrier := cantorRealsIn_mem
  refine ⟨cantorRealsIn M.carrier, hsub hX, ?_, fun x hx ↦ ?_, fun F hF hFc hFn ↦ ?_⟩
  · obtain ⟨i, hi, hiI⟩ := hasInjectionIn_trans hX (powersetIn_mem hw) aleph1In_mem
      hasInjectionIn_cantorRealsIn_powerset_omega hCH
    rw [proper_preserves_aleph1 M _ (millerIterPoset_isProper M) hG]
    exact ⟨i, hsub hi, hiI⟩
  · obtain ⟨h, hx⟩ := mem_cantorRealsIn.mp hx
    exact mem_cantorRealsIn.mpr ⟨hsub h, hx⟩
  obtain ⟨S, hS, hSF, hstep, havoid⟩ := exists_chain hF hFc hFn
  have hlen : StrictMono fun i : ℕ ↦ len (apply S (zfNat i)) :=
    strictMono_nat_of_lt_succ fun i ↦ (hstep i).2
  have hSB (i : ℕ) : apply S (zfNat i) ∈ rndBinSeqs := apply_mem_codomain hSF (zfNat_mem_omega i)
  obtain ⟨V, hV, v, hv, hwidth, hmono, -, hadd⟩ := exists_tower (M := M.carrier)
  have hup {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn M.carrier) :
      f ∈ omegaFunsIn (M.extend (millerIterPoset M) hG).carrier :=
    mem_omegaFunsIn.mpr ⟨hsub (mem_omegaFunsIn.mp hf).1, (mem_omegaFunsIn.mp hf).2⟩
  obtain ⟨f, hf, hfS⟩ := exists_lengths (hup hV) hv hS hSF
  obtain ⟨U, hU⟩ := exists_pPoint_of_ch hCH
  obtain ⟨b, hbU, hgap⟩ := exists_gaps hU (millerIter_generates M hU (ZFSet.mem_insert _ _) hG) hf
  have hb := hU.mem_model hbU
  have hbi := hU.infinite hbU
  obtain ⟨e, he, hnext⟩ := exists_next hb hbi
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  obtain ⟨κ, hκ, hκI⟩ : HasInjectionIn M.carrier (finSeqs rndBinSeqs.{u}) ZFSet.omega :=
    hasInjectionIn_trans (finSeqs_mem_of_mem hBM) (finSeqs_mem_of_mem hw) hw
      (hasInjectionIn_finSeqs_map hBM hw isCountableIn_rndBinSeqs)
      (hasInjectionIn_finSeqs_card hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
        (finSeqs_mem_of_mem hw))
  obtain ⟨d, hd, hbound⟩ := exists_bound he hκ hκI.1
  obtain ⟨g, hg, hgz⟩ := exists_codes (hup he) (hsub hκ) hκI.1 hS hSF hlen
  obtain ⟨A, hA, hAF, hAg⟩ := localization M hG hd hV
    (fun n k h ↦ zfNat_injective ((hv n).symm.trans h) ▸ hwidth n) hg (by
      intro n hn
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨m, hm, -⟩ := nat_apply he n
      obtain ⟨z, hz, hzg, -, hl, -⟩ := hgz n m hm
      have h := hbound _ hn z hz (hm.symm ▸ hl)
      rw [hzg] at h
      exact (isOrdinal_omega.mem (apply_mem_codomain (mem_omegaFunsIn.mp hd).2 hn)).isTransitive
        _ h)
  obtain ⟨x, hx, hxF, hxs⟩ := exists_guess he hκ hκI hV hv hmono hadd hA hAF
    fun n hn ↦ (hAg n hn).2
  obtain ⟨r, hr, hrx⟩ := exists_real hb hbi.1 he hnext hx hxF fun n hn ↦ (hxs n hn).1
  refine ⟨r, hr, fun T hT hbody ↦ ?_⟩
  have hrF := (mem_cantorRealsIn.mp hr).2
  obtain ⟨t, ht⟩ := havoid T hT
  obtain ⟨n, m, c, hKn, hnc, hnm, hnb, hmb, hnone, hfm⟩ := hgap (len (apply S (zfNat t)) + 1)
  have hnw := zfNat_mem_omega.{u} n
  have hem : apply e (zfNat n) = zfNat m := by
    obtain ⟨m', hm', -⟩ := nat_apply he n
    obtain ⟨h₁, h₂, h₃⟩ := hnext n m' hm'
    have h₄ := h₃ m hmb hnm
    have h₅ : m ≤ m' := not_lt.mp fun h ↦ hnone m' h₂ h h₁
    rw [hm', le_antisymm h₄ h₅]
  rw [hfS c] at hfm
  have hfm := zfNat_mem_iff.mp hfm
  obtain ⟨z, hz, hzg, hzS, hl, hall⟩ := hgz n m hem
  have hzA : apply κ z ∈ apply A (zfNat n) := hzg.symm ▸ (hAg _ hnw).1
  have hread {i s : ZFSet.{u}} (h : ZFSet.pair i s ∈ z) : apply S i = s :=
    apply_eq_of_mem (isFunction_of_isFunc hSF) (hzS h)
  have hchain : Chain ZFSet.omega rndBinSeqs z := by
    intro i hi _ _ hi' s hs s' hs' his his'
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    subst hi'
    have h₁ : apply S (zfNat i) = s := hread his
    have h₂ : apply S (zfNat (i + 1)) = s' := hread his'
    obtain ⟨h₃, h₄⟩ := hstep i
    rw [h₁, h₂] at h₃ h₄
    exact ⟨h₃, _, zfNat_mem_omega _, dom_len hs, (dom_len hs').symm ▸ zfNat_mem_iff.mpr h₄⟩
  have hrich : Rich ZFSet.omega rndBinSeqs V (zfNat n) z := by
    have hVF := (mem_omegaFunsIn.mp hV).2
    exact ⟨_, zfNat_mem_omega c, zfNat_subset_iff.mpr hnc, _, zfNat_mem_omega (c + 1), rfl, _,
      zfNat_mem_omega (v (c + 1)), hv (c + 1) ▸ pair_apply_mem (isFunction_of_isFunc hVF)
        ((dom_eq_of_isFunc hVF).symm ▸ zfNat_mem_omega _), _, hSB _, hall _ hfm.le⟩
  obtain ⟨hdx, hhit⟩ := hxs _ hnw
  obtain ⟨i, hi, _, -, rfl, s, hs, s', hs', his, his', hns, hp⟩ :=
    hhit z hz hzA (hem.symm ▸ hl) hchain hrich
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain rfl : apply S (zfNat i) = s := hread his
  obtain rfl : apply S (zfNat (i + 1)) = s' := hread his'
  have hni : n ≤ len (apply S (zfNat i)) := by
    rw [dom_len hs] at hns
    exact zfNat_subset_iff.mp fun _ h ↦ hns _ h
  have hti : t < i := hlen.lt_iff_lt.mp (show len (apply S (zfNat t)) < _ by omega)
  obtain ⟨q, hq, hqr, hdq⟩ := cut hrF (n := len (apply S (zfNat (i + 1))))
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _))
  obtain ⟨r', hr', hrq, hrT⟩ := ht i hti q hq (hdq.trans (dom_len hs').symm) (by
    intro p hps
    refine or_iff_not_imp_left.mpr fun hpi ↦ ?_
    have hpx := (hp p hps).resolve_left hpi
    obtain ⟨j, hj, a, -, rfl⟩ := seq_pair hs' hps
    have hjd : j ∉ dom (apply S (zfNat i)) := fun hj' ↦ by
      obtain ⟨w, hw⟩ := mem_dom.mp hj'
      exact hpi (seq_unique hs' ((hstep i).1 hw) hps ▸ hw)
    have hjx : j ∈ dom (apply x (zfNat n)) := mem_dom.mpr ⟨a, hpx⟩
    rw [hdx, hem] at hjx
    obtain ⟨j, hjm, rfl⟩ := mem_zfNat_nat_iff.mp hjx
    rw [dom_len hs, zfNat_mem_iff, not_lt] at hjd
    have hjr := hrx n m j hnb hem (hni.trans hjd) hjm a hpx
    rw [dom_len hs', ← hdq] at hj
    obtain ⟨w, hw⟩ := mem_dom.mp hj
    exact (isFunction_of_isFunc hrF).2 _ _ _ (hqr hw) hjr ▸ hw)
  exact hrT (hbody r' hr' fun _ h ↦ hqr (hrq h))

end TopologyByExample.Forcing

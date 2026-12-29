/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Submodels.CountableModel
public import TopologyByExample.Forcing.ThinSets.Order
import TopologyByExample.Forcing.Definability.PurePairs

/-!
# Meeting a dense set with prescribed new points

For each dense set and condition, there is a member of the ideal any tail of
which suffices to meet the dense set. Otherwise the bad sets form a cofinal
family and we can promise to add points only inside one of them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets

open TransitiveModel PPointLimit
open FarRelationRows (fst snd fst_pair snd_pair definable_fst fst_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X I a b c f p q D K l θ : ZFSet.{u}}

local notation "𝒯" => finSubsetsIn V X

/-- A common almost upper bound for the members of the ideal in `K`. -/
@[expose] def Bounds (I T K c : ZFSet.{u}) : Prop :=
  ∀ a ∈ I, a ∈ K → Almost T a c

theorem Bounds.tail (hX : X ∈ V) (h : Bounds I 𝒯 K c) (hf : f ∈ 𝒯) :
    Bounds I 𝒯 K (c \ f) :=
  fun a ha haK ↦ (h a ha haK).trans hX ⟨f, hf, fun _ hx hn ↦ ZFSet.mem_sdiff.mpr ⟨hx, hn⟩⟩

theorem components (hK : Model V θ K) (hp : p ∈ conds V X I) (hpK : p ∈ K) :
    fst p ∈ K ∧ promises p ∈ K ∧ I ∈ K ∧ 𝒯 ∈ K := by
  rw [eq_cond hp] at hpK
  obtain ⟨h₁, h₂⟩ := hK.unpair hpK
  obtain ⟨h₃, h₄⟩ := hK.unpair h₂
  exact ⟨h₁, h₃, hK.unpair h₄⟩

namespace IsPIdeal

variable (S : IsPIdeal V X I)

include S

theorem exists_bounds (hK : Model V θ K) : ∃ c ∈ I, Bounds I 𝒯 K c := by
  have h := inter_mem S.mem hK.elem.1
  obtain ⟨c, hc, hu⟩ := S.upper h (fun _ hx ↦ (ZFSet.mem_inter.mp hx).1)
    (isCountableIn_of_subset h hK.elem.1 (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2) hK.elem.2.1)
  exact ⟨c, hc, fun _ ha haK ↦ hu _ (ZFSet.mem_inter.mpr ⟨ha, haK⟩)⟩

/-- Any tail of `a` suffices for meeting `D`. -/
theorem exists_catch (hp : p ∈ conds V X I) (hD : D ∈ V) (hd : S.poset.IsDense D) :
    ∃ a ∈ I, ∀ f ∈ 𝒯, ∃ q ∈ D, S.poset.Le q p ∧
      ∀ x ∈ fst q, x ∉ fst p → x ∈ a ∧ x ∉ f := by
  let Bad (c : ZFSet.{u}) := ¬ ∃ q ∈ D, ZFSet.pair q p ∈ S.poset.le ∧
    ∀ x ∈ fst q, x ∉ fst p → x ∈ c
  have hb : Definable1 V Bad := by
    have hpV := trans S.conds_mem hp
    have hl := S.poset.le_mem
    have hfst := fst_mem hpV
    unfold Bad
    zfdef [definable_fst]
    exact fun _ ↦ fst_mem
  by_contra hn
  let H := ZFSet.sep Bad I
  have hc : Cofinal I 𝒯 H := by
    intro a ha
    by_contra h
    refine hn ⟨a, ha, fun f hf ↦ ?_⟩
    have hf' := mem_of_mem_finSubsetsIn S.space hf
    have haf := S.mono (sdiff_mem (trans S.mem ha) hf') (fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1) ha
    have h' : ¬ Bad (a \ f) := fun h' ↦ h ⟨_, ZFSet.mem_sep.mpr ⟨haf, h'⟩,
      f, hf, fun _ hx hh ↦ ZFSet.mem_sdiff.mpr ⟨hx, hh⟩⟩
    obtain ⟨q, hq, hqp, hfit⟩ := not_not.mp h'
    exact ⟨q, hq, hqp, fun _ hx hh ↦ ZFSet.mem_sdiff.mp (hfit _ hx hh)⟩
  obtain ⟨q, hqp, hz⟩ := S.add_promise hp (sep_mem_of_definable hb S.mem) ZFSet.sep_subset hc
  obtain ⟨r, hr, hrq⟩ := hd q hqp.mem_left
  have h := (mem_conds (S.le_iff.mp hrq).1).2.2 _ ((S.le_iff.mp hrq).2.2.2 hz)
  rw [Keeps, snd_pair, fst_pair] at h
  obtain ⟨e, he, -, he', -⟩ := h _ S.empty
  exact (ZFSet.mem_sep.mp he).2 ⟨r, hr, hrq.trans hqp, he'⟩

/-- The dense-set lemma can be expressed by a bounded formula. -/
private def Hits (p b a f l q : ZFSet.{u}) : Prop :=
  ZFSet.pair q p ∈ l ∧ ∃ s y, q = ZFSet.pair s y ∧ ∀ x ∈ s, x ∉ b → x ∈ a ∧ x ∉ f

omit S in
private theorem hits_def (p b a f l q : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Hits (ρ p) (ρ b) (ρ a) (ρ f) (ρ l) (ρ q) :=
  .and (.pair_mem q p l) (.bex_pair q (.ball 1 (.imp (.not (.mem 0 (b + 3)))
    (.and (.mem 0 (a + 3)) (.not (.mem 0 (f + 3)))))))

/-- A target attainable on every tail of some member of the ideal can be
met in the submodel using only points from the common bound. -/
theorem step_of_catch (hK : Model V θ K) (hl : S.poset.le ∈ K)
    (hp : p ∈ conds V X I) (hpK : p ∈ K) (hD : D ∈ K)
    (hd : ∃ a ∈ I, ∀ f ∈ 𝒯, ∃ q ∈ D, S.poset.Le q p ∧
      ∀ x ∈ fst q, x ∉ fst p → x ∈ a ∧ x ∉ f)
    (hc : Bounds I 𝒯 K c) :
    ∃ q ∈ D, q ∈ K ∧ S.poset.Le q p ∧ ∀ x ∈ fst q, x ∉ fst p → x ∈ c := by
  obtain ⟨hb, -, hI, ht⟩ := components hK hp hpK
  have hh : ∃ a ∈ I, ∀ f ∈ 𝒯, ∃ q ∈ D, Hits p (fst p) a f S.poset.le q := by
    obtain ⟨a, ha, h⟩ := hd
    refine ⟨a, ha, fun f hf ↦ ?_⟩
    obtain ⟨q, hq, hqp, hfit⟩ := h f hf
    exact ⟨q, hq, hqp, _, _, eq_cond (S.le_iff.mp hqp).1, hfit⟩
  obtain ⟨a, haK, ha, hh⟩ := hK.witness hI
    (P := fun a ↦ ∀ f ∈ 𝒯, ∃ q ∈ D, Hits p (fst p) a f S.poset.le q)
    (.ball 1 (.bex 3 (hits_def 5 6 2 1 7 0))) [𝒯, D, p, fst p, S.poset.le]
    (by simp [ht, hD, hpK, hb, hl]) (fun _ _ ↦ Iff.rfl) hh
  obtain ⟨g, hg, hc'⟩ := hc a ha haK
  have hf := mem_finSubsetsIn_of_subset (G := a \ c) S.space hg fun x hx ↦ by
    obtain ⟨hx, hn⟩ := ZFSet.mem_sdiff.mp hx
    exact by_contra fun hg ↦ hn (hc' x hx hg)
  have hfK := hK.finite_mem hpK (finite_of_mem_finSubsetsIn S.space hf)
    fun _ hx ↦ hK.countable_subset haK (S.countable ha) (ZFSet.mem_sdiff.mp hx).1
  obtain ⟨q, hqK, hq, hqp, s, y, he, hfit⟩ := hK.witness hD
    (P := Hits p (fst p) a (a \ c) S.poset.le)
    (hits_def 1 2 3 4 5 0) [p, fst p, a, a \ c, S.poset.le]
    (by simp [hpK, hb, haK, hfK, hl]) (fun _ _ ↦ Iff.rfl) (hh _ hf)
  refine ⟨q, hq, hqK, hqp, fun x hx hn ↦ ?_⟩
  rw [he, fst_pair] at hx
  obtain ⟨ha, hf⟩ := hfit x hx hn
  exact by_contra fun hc ↦ hf (ZFSet.mem_sdiff.mpr ⟨ha, hc⟩)

/-- **Meeting a dense set in an elementary submodel.** If `c` almost contains
the members of the ideal in the model, we can add points only from `c`. -/
theorem exists_dense_step (hK : Model V θ K) (hl : S.poset.le ∈ K)
    (hp : p ∈ conds V X I) (hpK : p ∈ K) (hD : D ∈ K) (hd : S.poset.IsDense D)
    (hc : Bounds I 𝒯 K c) :
    ∃ q ∈ D, q ∈ K ∧ S.poset.Le q p ∧ ∀ x ∈ fst q, x ∉ fst p → x ∈ c :=
  S.step_of_catch hK hl hp hpK hD (S.exists_catch hp (hK.trans hD) hd) hc

end IsPIdeal

end TopologyByExample.Forcing.ThinSets

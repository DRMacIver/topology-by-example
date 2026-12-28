/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointFar.Params
public import TopologyByExample.Forcing.JointFar.Shrink
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.JointFar.Dense

/-!
# One step in a countable elementary submodel

Let `K` be a countable elementary submodel containing the poset, and let `O` be a usable set with an
index `t`.

* For a condition `p` and a dense set `D` in `K` there is a member of `D` below `p` in `K` all of
  whose new ultrafilters are ultrafilters of the index `t` for `O`. For the proof we apply the task
  given by the theorem on dense sets.
* Each promise in `K` has a bound below `K ∩ ω₁`.
* A promise is kept, and a mark is respected, after passing to a smaller usable set and a larger
  index.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E Z k B : ZFSet.{u}}
variable {D K O Q R f p q t β γ θ : ZFSet.{u}} {σ : ZFSet.{u} → ZFSet.{u}}

/-- The bounded formula of the theorem on dense sets. -/
private def CatchB (V : Set ZFSet.{u}) [TransitiveModel V] (k B D p L N R γ β : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ aleph1In V, (∃ b ∈ realsIn V, ZFSet.pair β b ∈ B ∧ ZFSet.pair ξ b ∈ k) → ∀ W ∈ realsIn V,
    InsideB (realsIn V) ZFSet.omega R k ξ W → ∃ q ∈ D, ZFSet.pair q p ∈ L ∧ ∀ η ∈ aleph1In V,
      ZFSet.pair q η ∈ N → ZFSet.pair p η ∉ N →
        ZFSet.pair η W ∈ k ∧ ∃ b ∈ realsIn V, ZFSet.pair γ b ∈ B ∧ ZFSet.pair η b ∈ k

/-- The set of pairs of a condition and one of its ultrafilters belongs to the submodel. -/
private theorem exists_points (hK : Model V θ K) (hP : jconds V E Z k B ∈ K) :
    ∃ N ∈ K, ∀ q ∈ jconds V E Z k B, ∀ η, ZFSet.pair q η ∈ N ↔ η ∈ sup q := by
  have hne : ∃ x, x ∈ K := ⟨_, hP⟩
  have h2 := un_mem hK hP
  have h4 := un_mem hK h2
  have h1 := hK.aleph1 hP
  refine ⟨_, sep_mem_model hK (Model.prod_mem hK hP h1) (R := fun x ↦ ∃ q ∈ jconds V E Z k B,
    ∃ η ∈ aleph1In V, x = ZFSet.pair q η ∧ ∃ a ∈ un (jconds V E Z k B),
      ∃ c ∈ un (jconds V E Z k B), q = ZFSet.pair a c ∧ ∃ s ∈ un (un (jconds V E Z k B)),
        ∃ b ∈ un (un (jconds V E Z k B)), a = ZFSet.pair s b ∧ η ∈ s) (by bdef hne),
          fun q hq η ↦ ?_⟩
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨-, q', -, η', -, he, a, -, c, -, rfl, s, -, b, -, rfl, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rwa [sup, fst_pair, fst_pair]
  · intro h
    have hη := (JointSetting.mem_supps hq).2.1 h
    have he := eq_jcond hq
    have hq' := hq
    rw [he, jcond] at hq'
    obtain ⟨h1, h2⟩ := mem_un hq'
    obtain ⟨h3, h4⟩ := mem_un h1
    exact ⟨⟨hq, hη⟩, q, hq, η, hη, rfl, _, h1, _, h2, he, _, h3, _, h4, rfl, h⟩

namespace JointSetting

variable (S : JointSetting V E Z k B)

include S

/-- **Dense sets of a submodel.** Below a condition of the submodel a dense set of the submodel has
a member in the submodel all of whose new ultrafilters are ultrafilters of a given index. -/
theorem exists_dense_step (hK : Model V θ K) (hP : jconds V E Z k B ∈ K) (hL : S.poset.le ∈ K)
    (hp : p ∈ jconds V E Z k B) (hpK : p ∈ K) (hDK : D ∈ K) (hDs : D ⊆ jconds V E Z k B)
    (hd : ∀ q ∈ jconds V E Z k B, ∃ r ∈ D, JLe k B r q) (hO : Usable V E k B K O)
    (ht : t ∈ indices V E K) :
    ∃ q ∈ D, q ∈ K ∧ JLe k B q p ∧ ∀ η ∈ sup q, η ∉ sup p → IsPoint V E k B K O t η := by
  obtain ⟨hKp, -⟩ := S.params_mem hK hP
  have hE := hKp.rels
  have hk := hKp.list
  have hB := hKp.seq
  have hr := hKp.real
  have h1 := hK.aleph1 hP
  have hω := hK.omega_mem hP
  have hne : ∃ x, x ∈ K := ⟨_, hP⟩
  have hKω {x} (h : x ∈ aleph1In V) := isOrdinal_aleph1In.isTransitive x h
  obtain ⟨N, hN, hNm⟩ := exists_points hK hP
  have h11 := Model.prod_mem hK h1 h1
  let L := S.poset.le
  have hLK : L ∈ K := hL
  let C (x : ZFSet.{u}) : Prop := ∃ R ∈ E, ∃ γ ∈ aleph1In V, ∃ β ∈ aleph1In V,
    ∃ c ∈ ZFSet.prod (aleph1In V) (aleph1In V), c = ZFSet.pair γ β ∧ x = ZFSet.pair R c ∧
      CatchB V k B D p L N R γ β
  have hdK := sep_mem_model hK (Model.prod_mem hK hE h11) (R := C)
    (by unfold C CatchB InsideB; bdef hne)
  set d := ZFSet.sep C (ZFSet.prod E (ZFSet.prod (aleph1In V) (aleph1In V)))
  have hdm {R γ β} : ZFSet.pair R (ZFSet.pair γ β) ∈ d ↔ R ∈ E ∧ γ ∈ aleph1In V ∧
      β ∈ aleph1In V ∧ CatchB V k B D p L N R γ β := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨h1, h2, h3⟩, R', -, γ', -, β', -, c, -, rfl, he, h⟩
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨h1, h2, h3, h⟩
    · rintro ⟨h1, h2, h3, h⟩
      exact ⟨⟨h1, h2, h3⟩, R, h1, γ, h2, β, h3, _, ZFSet.pair_mem_prod.mpr ⟨h2, h3⟩, rfl, rfl, h⟩
  have hdT : IsTask V E d := fun R hR γ hγ ↦ by
    have T := S.setting R hR
    obtain ⟨β, hβ, h⟩ := S.exists_catch hR hp (hK.trans hDK) hDs hd hγ
    refine ⟨β, hβ, hdm.mpr ⟨hR, hγ, hβ, fun ξ hξ hb W hW hi ↦ ?_⟩⟩
    obtain ⟨q, hq, hqp, h⟩ := h ξ hξ ((T.in_apply_iff hβ).mpr hb) W hW
      ((Setting.inside_iff hW).mpr hi)
    refine ⟨q, hq, S.le_iff.mpr ⟨hDs hq, hp, hqp⟩, fun η _ hηq hηp ↦ ?_⟩
    obtain ⟨h3, h4⟩ := h η ((hNm q (hDs hq) η).mp hηq) fun h ↦ hηp ((hNm p hp η).mpr h)
    exact ⟨h3, (T.in_apply_iff hγ).mp h4⟩
  obtain ⟨R, hR, hRK, γ, hγ, β, hβ, hcat, W, hW, hWK, y, hy, hyβ, ⟨F, hF, hyF, hWF⟩, hpt⟩ :=
    hKp.exists_task hO ht hdK hdT
  have T := S.setting R hR
  obtain ⟨hγK, hγ1⟩ := ZFSet.mem_inter.mp hγ
  obtain ⟨hyK, hy1⟩ := ZFSet.mem_inter.mp hy
  obtain ⟨hβK, hβ1⟩ := ZFSet.mem_inter.mp hβ
  obtain ⟨-, -, -, hcat⟩ := hdm.mp hcat
  -- a smaller set in the submodel
  obtain ⟨W₂, hW₂, h2, h3⟩ := T.between (co_mem hW) hF hWF
  obtain ⟨W₂, hW₂K, h⟩ := hK.pick (sep_mem_model hK hr (R := fun W₂ ↦ (∃ C ∈ realsIn V,
    (∀ n ∈ ZFSet.omega.{u}, (n ∈ C → n ∉ W) ∧ (n ∉ W → n ∈ C)) ∧ ZFSet.pair C W₂ ∈ R) ∧
      InsideB (realsIn V) ZFSet.omega R k y W₂) (by unfold InsideB; bdef hne))
    ⟨W₂, ZFSet.mem_sep.mpr ⟨hW₂, ⟨_, co_mem hW, fun n hn ↦ ⟨fun h ↦ (mem_co.mp h).2,
      fun h ↦ mem_co.mpr ⟨hn, h⟩⟩, h2⟩, (Setting.inside_iff hW₂).mp ⟨F, hF, hyF, h3⟩⟩⟩
  obtain ⟨hW₂, ⟨C', hC', hCW, h2⟩, h3⟩ := ZFSet.mem_sep.mp h
  obtain rfl : C' = co W := ZFSet.ext fun n ↦ ⟨fun hn ↦ mem_co.mpr ⟨sub_omega hC' hn,
    (hCW n (sub_omega hC' hn)).1 hn⟩, fun hn ↦ (hCW n (mem_co.mp hn).1).2 (mem_co.mp hn).2⟩
  -- the member of the dense set
  obtain ⟨q, hqK, h⟩ := hK.pick (sep_mem_model hK hDK (R := fun q ↦ ZFSet.pair q p ∈ L ∧
    ∀ η ∈ aleph1In V, ZFSet.pair q η ∈ N → ZFSet.pair p η ∉ N → ZFSet.pair η W₂ ∈ k ∧
      ∃ b ∈ realsIn V, ZFSet.pair γ b ∈ B ∧ ZFSet.pair η b ∈ k) (by bdef hne))
    (let ⟨q, hq, h⟩ := hcat y hy1 ((T.in_apply_iff hβ1).mp hyβ) W₂ hW₂ h3;
      ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩⟩)
  obtain ⟨hqD, hqp, h⟩ := ZFSet.mem_sep.mp h
  have hq := hDs hqD
  obtain ⟨-, hqs, hqc⟩ := mem_supps hq
  refine ⟨q, hqD, hqK, (S.le_iff.mp hqp).2.2, fun η hη hηp ↦ ?_⟩
  have hη1 := hqs hη
  obtain ⟨h4, h5⟩ := h η hη1 ((hNm q hq η).mpr hη) fun h ↦ hηp ((hNm p hp η).mp h)
  have h5 := (T.in_apply_iff hγ1).mpr h5
  refine hpt η (ZFSet.mem_inter.mpr ⟨hK.countable_subset (parts_mem hK hq hqK).2.2.1 hqc hη, hη1⟩)
    (fun ζ hζ ↦ ?_) ⟨W₂, hW₂, h4, h2⟩
  exact S.up h5 (S.seq_reals (hKω hγ1 hζ)) (T.seq_anti hγ1 hζ)

end JointSetting

namespace Tame

variable (S : Tame V E Z k B) (hK : ParModel V θ K E k B)

include S hK

/-- The bound of a promise of the submodel can be found in the submodel. -/
theorem exists_bound_model (hZK : Z ∈ K) (hR : R ∈ E) (hRK : R ∈ K) (hfK : f ∈ K)
    (hf : IsPromise V R k B f) :
    ∃ β ∈ Model.height V K, ∀ z ∈ Z, apply B β ∈ z → Often V (Around V R z) f := by
  have hM := hK.toModel
  have h1 := hM.aleph1 hfK
  have hω := hM.omega_mem hfK
  have hne : ∃ x, x ∈ K := ⟨f, hfK⟩
  have hB := hK.seq
  have hr := hK.real
  have T := S.setting R hR
  have hF := isFunction_of_isFunc T.seq_func
  obtain ⟨β, hβ, h⟩ := S.exists_bound R hR f (hM.trans hfK) hf
  let A (z W : ZFSet.{u}) : Prop := ∃ F ∈ realsIn V, F ∈ z ∧ ∃ C ∈ realsIn V,
    (∀ n ∈ ZFSet.omega.{u}, (n ∈ C → n ∉ W) ∧ (n ∉ W → n ∈ C)) ∧ ZFSet.pair C F ∈ R
  let Q (β : ZFSet.{u}) : Prop := ∀ z ∈ Z, (∃ b ∈ realsIn V, ZFSet.pair β b ∈ B ∧ b ∈ z) →
    ∀ γ ∈ aleph1In V, ∃ α ∈ aleph1In V, ∃ W ∈ realsIn V, ZFSet.pair α W ∈ f ∧ A z W ∧ γ ∈ α
  have hm := sep_mem_model hM h1 (R := Q) (by unfold Q A; bdef hne)
  have hA {z W : ZFSet.{u}} (hW : W ∈ realsIn V) : Around V R z W ↔ A z W := by
    refine exists_congr fun F ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
    constructor
    · exact fun h ↦ ⟨_, co_mem hW, fun n hn ↦ ⟨fun h ↦ (mem_co.mp h).2,
        fun h ↦ mem_co.mpr ⟨hn, h⟩⟩, h⟩
    · rintro ⟨C, hC, h, h'⟩
      obtain rfl : C = co W := ZFSet.ext fun n ↦ ⟨fun hn ↦ mem_co.mpr
        ⟨sub_omega hC hn, (h n (sub_omega hC hn)).1 hn⟩, fun hn ↦
          (h n (mem_co.mp hn).1).2 (mem_co.mp hn).2⟩
      exact h'
  have hs {β z : ZFSet.{u}} (hβ : β ∈ aleph1In V) :
      apply B β ∈ z ↔ ∃ b ∈ realsIn V, ZFSet.pair β b ∈ B ∧ b ∈ z := by
    constructor
    · exact fun h ↦ ⟨_, T.seq_reals hβ,
        pair_apply_mem hF ((dom_eq_of_isFunc T.seq_func).symm ▸ hβ), h⟩
    · rintro ⟨b, -, h, h'⟩
      rwa [apply_eq_of_mem hF h]
  have hiff {β} (hβ : β ∈ aleph1In V) :
      (∀ z ∈ Z, apply B β ∈ z → Often V (Around V R z) f) ↔ Q β :=
    forall₂_congr fun z _ ↦ imp_congr (hs hβ) (forall₂_congr fun γ _ ↦ exists_congr fun α ↦
      and_congr_right fun _ ↦ exists_congr fun W ↦ and_congr_right fun hW ↦
        and_congr_right fun _ ↦ and_congr_left fun _ ↦ hA hW)
  obtain ⟨β', hβ'K, hβ'⟩ := hM.pick hm ⟨β, ZFSet.mem_sep.mpr ⟨hβ, (hiff hβ).mp h⟩⟩
  obtain ⟨hβ', h'⟩ := ZFSet.mem_sep.mp hβ'
  exact ⟨β', ZFSet.mem_inter.mpr ⟨hβ'K, hβ'⟩, (hiff hβ').mpr h'⟩

/-- A promise is kept after passing to a smaller usable set and a larger index. -/
theorem refine_promise (hσ : Side V E k B K σ) (hOr : O ∈ realsIn V) (hO : Usable V E k B K O)
    (ht : t ∈ indices V E K) (hQ : Q ∈ E) (hQK : Q ∈ K) (hfV : f ∈ V)
    (hb : ∃ β ∈ Model.height V K, ∀ z ∈ Z, apply B β ∈ z → Often V (Around V (σ Q) z) f) :
    ∃ O' ∈ realsIn V, Usable V E k B K O' ∧ ∃ t' ∈ indices V E K,
      (∀ y, IsPoint V E k B K O' t' y → IsPoint V E k B K O t y) ∧
        Often V (fun W ↦ ∀ y, IsPoint V E k B K O' t' y → In k y W) f := by
  obtain ⟨β, hβ, hb⟩ := hb
  obtain ⟨G, hG, hu, u, hu', h⟩ := S.exists_kept hK hσ hOr hO hQ hQK hfV hβ hb
  obtain ⟨t', ht', h1, h2⟩ := hK.exists_above S.directed ht hu'
  exact ⟨_, inter_reals hOr hG, hu, t', ht',
    fun y hy ↦ hy.mono (fun _ h ↦ (ZFSet.mem_inter.mp h).1) h1,
    h.mono fun _ _ _ hW h ↦ ⟨hW, fun y hy ↦ h y (hy.mono (fun _ h ↦ h) h2)⟩⟩

/-- A mark is respected after passing to a smaller usable set. -/
theorem refine_mark (hσ : Side V E k B K σ) (hOr : O ∈ realsIn V) (hO : Usable V E k B K O)
    (hQ : Q ∈ E) (hQK : Q ∈ K) :
    ∃ O' ∈ realsIn V, Usable V E k B K O' ∧
      (∀ y, IsPoint V E k B K O' t y → IsPoint V E k B K O t y) ∧
        ∃ G ∈ realsIn V, ∃ b ∈ realsIn V, Far (σ Q) G b ∧
          (∃ γ ∈ aleph1In V, AlmostSubset (apply B γ) b) ∧
            ∀ y, IsPoint V E k B K O' t y → In k y G := by
  obtain ⟨G, hG, hu, b, hb, h1, h2⟩ := S.exists_usable_apart hK hσ hOr hO hQ hQK
  have hO' := inter_reals hOr hG
  exact ⟨_, hO', hu, fun y hy ↦ hy.mono (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
    ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h ↦ h⟩, G, hG, b, hb, h1, h2, fun y hy ↦
      S.up (S.in_of_isPoint hO' hy) hG (.of_subset fun _ h ↦ (ZFSet.mem_inter.mp h).2)⟩

end Tame

end TopologyByExample.Forcing.FarRelationRows.Joint

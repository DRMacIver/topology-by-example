/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
public import TopologyByExample.Forcing.TreePoset.Iso
public import TopologyByExample.Forcing.JointFar.Poset
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.TreePoset.Fusion
import TopologyByExample.Forcing.JointFar.Step

/-!
# The poset for a family of relations of being far is totally proper

Let `K` be a countable elementary submodel. We build a decreasing sequence of conditions `pₙ ∈ K`
together with usable sets `Oₙ` and indices `tₙ`, such that the ultrafilters of `tₙ₊₁` for `Oₙ₊₁` are
ultrafilters of `tₙ` for `Oₙ`, and all new ultrafilters of `pₙ₊₁` are ultrafilters of `tₙ` for
`Oₙ`. We meet all dense sets in `K`. For each promise of some `pₘ` we choose a later step such that
uncountably many of the sets of the promise which belong to all ultrafilters added so far belong to
all ultrafilters of the index. For each mark we choose a later step such that all ultrafilters of
the index contain a set which is far from a set almost containing a member of the sequence. So the
sequence has a lower bound, and the poset is totally proper.

If `h` is an isomorphism of `K` with another submodel which fixes the poset, we treat the images of
the promises and of the marks in the same construction. The lower bound is then also below all
`h(pₙ)`, and the poset satisfies Shelah's isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset PPointLimit ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E Z k B : ZFSet.{u}}
variable {K K' K₁ K₂ O O' R θ f g h m p q t t' u x y z : ZFSet.{u}}

/-! ### The relation between two steps -/

/-- Uncountably many sets in `f` belong to all ultrafilters in `q` but not in `u` and to all
ultrafilters of the index `t` for `O`. -/
private def Kept (V : Set ZFSet.{u}) [TransitiveModel V] (E k B K u q O t f : ZFSet.{u}) : Prop :=
  Often V (fun W ↦ (∀ η ∈ sup q, η ∉ sup u → In k η W) ∧
    ∀ η ∈ Model.height V K, IsPoint V E k B K O t η → In k η W) f

/-- Some set which is far for `R` from a set almost containing a member of the sequence belongs to
all ultrafilters of the index `t` for `O`. -/
private def Marked (V : Set ZFSet.{u}) [TransitiveModel V] (E k B K O t R : ZFSet.{u}) : Prop :=
  ∃ G ∈ reals V, ∃ b ∈ reals V, Far R G b ∧ (∃ γ ∈ aleph1In V, AlmostSubset (apply B γ) b) ∧
    ∀ η ∈ Model.height V K, IsPoint V E k B K O t η → In k η G

/-- All ultrafilters of `t'` for `O'` are ultrafilters of `t` for `O`. -/
private def Sub (V : Set ZFSet.{u}) [TransitiveModel V] (E k B K O' t' O t : ZFSet.{u}) : Prop :=
  ∀ η ∈ Model.height V K, IsPoint V E k B K O' t' η → IsPoint V E k B K O t η

private theorem Kept.mono (hf : Kept V E k B K u q O t f) (hs : Sub V E k B K O' t' O t) :
    Kept V E k B K u q O' t' f :=
  Often.mono hf fun _ _ _ hW h ↦ ⟨hW, h.1, fun η hη h' ↦ h.2 η hη (hs η hη h')⟩

private theorem Marked.mono (hR : Marked V E k B K O t R) (hs : Sub V E k B K O' t' O t) :
    Marked V E k B K O' t' R :=
  let ⟨G, hG, b, hb, h1, h2, h3⟩ := hR
  ⟨G, hG, b, hb, h1, h2, fun η hη h ↦ h3 η hη (hs η hη h)⟩

/-- The stages of the construction: a condition of the submodel, a usable set and an index. -/
private def stages (V : Set ZFSet.{u}) [TransitiveModel V] (E Z k B K : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ fst x ∈ K ∧ Usable V E k B K (fst (snd x)))
    (ZFSet.prod (jconds V E Z k B) (ZFSet.prod (reals V) (indices V E K)))

private theorem mem_stages : ZFSet.pair p (ZFSet.pair O t) ∈ stages V E Z k B K ↔
    (p ∈ jconds V E Z k B ∧ O ∈ reals V ∧ t ∈ indices V E K) ∧ p ∈ K ∧ Usable V E k B K O := by
  rw [stages, ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, snd_pair, fst_pair,
    fst_pair]

/-- One step of the construction, for the element `z` of the submodel. -/
private def Step (V : Set ZFSet.{u}) [TransitiveModel V] (E Z k B K h z x y : ZFSet.{u}) : Prop :=
  (JLe k B (fst y) (fst x) ∧ Sub V E k B K (fst (snd y)) (snd (snd y)) (fst (snd x)) (snd (snd x)) ∧
    ∀ η ∈ sup (fst y), η ∉ sup (fst x) → IsPoint V E k B K (fst (snd x)) (snd (snd x)) η) ∧
  ((z ⊆ jconds V E Z k B ∧ ∀ a ∈ jconds V E Z k B, ∃ b ∈ z, JLe k B b a) →
    ∃ r ∈ z, r ∈ K ∧ JLe k B (fst y) r) ∧
  (∀ u ∈ jconds V E Z k B, ∀ g ∈ prm u, z = ZFSet.pair u g → JLe k B (fst x) u →
    Kept V E k B K u (fst y) (fst (snd y)) (snd (snd y)) (snd g) ∧
      Kept V E k B K u (fst y) (fst (snd y)) (snd (snd y)) (snd (apply h g))) ∧
  (z ∈ marks V E Z → Marked V E k B K (fst (snd y)) (snd (snd y)) (fst z) ∧
    Marked V E k B K (fst (snd y)) (snd (snd y)) (fst (apply h z)))

namespace JointSetting

variable (S : JointSetting V E Z k B)

include S

section Definability

variable {t₁ t₂ t₃ t₄ t₅ : (ℕ → ZFSet.{u}) → ZFSet.{u}}

private theorem definable_kept (hK : K ∈ V) (h₁ : DefTerm V t₁) (h₂ : DefTerm V t₂)
    (h₃ : DefTerm V t₃) (h₄ : DefTerm V t₄) (h₅ : DefTerm V t₅) :
    DefinablePred V fun ρ ↦ Kept V E k B K (t₁ ρ) (t₂ ρ) (t₃ ρ) (t₄ ρ) (t₅ ρ) := by
  have h1 := aleph1In_mem (M := V)
  have hk := S.list_mem
  unfold Kept Often
  exact .ball' (.const h1) (.bex' (.const h1) (.bex' (.const reals_mem) (.and
    (.mem' (.pair (.var 1) (.var 0)) h₅.shift.shift.shift) (.and (.and
      (.ball' (defTerm_sup h₂.shift.shift.shift) (.imp
        (.not (.mem' (.var 0) (defTerm_sup h₁.shift.shift.shift.shift)))
          (.mem' (.pair (.var 0) (.var 1)) (.const hk))))
      (.ball' (.const (inter_mem hK h1)) (.imp (definable_isPoint S.rels_mem hk S.seq_mem hK
        h₃.shift.shift.shift.shift h₄.shift.shift.shift.shift (.var 0))
          (.mem' (.pair (.var 0) (.var 1)) (.const hk)))))
      (.mem' (.var 2) (.var 1))))))

private theorem definable_marked (hK : K ∈ V) (h₁ : DefTerm V t₁) (h₂ : DefTerm V t₂)
    (h₃ : DefTerm V t₃) : DefinablePred V fun ρ ↦ Marked V E k B K (t₁ ρ) (t₂ ρ) (t₃ ρ) := by
  have h1 := aleph1In_mem (M := V)
  have hk := S.list_mem
  unfold Marked Far
  exact .bex' (.const reals_mem) (.bex' (.const reals_mem) (.and
    (.mem' (.pair (.var 1) (.var 0)) h₃.shift.shift) (.and
      (.bex' (.const h1) (definable2_almostSubset.app (defTerm_apply S.seq_mem (.var 0)) (.var 1)))
      (.ball' (.const (inter_mem hK h1)) (.imp (definable_isPoint S.rels_mem hk S.seq_mem hK
        h₁.shift.shift.shift h₂.shift.shift.shift (.var 0))
          (.mem' (.pair (.var 0) (.var 2)) (.const hk)))))))

private theorem definable_step (hK : K ∈ V) (hh : h ∈ V) :
    Definable3 V (Step V E Z k B K h) := by
  have h1 := S.jconds_mem
  have hk := S.list_mem
  have hB := S.seq_mem
  have hE := S.rels_mem
  have hδ := inter_mem hK (aleph1In_mem (M := V))
  have hle := S.definable_jle
  have ho {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ fst (snd (ρ n)) :=
    defTerm_fst (defTerm_snd (.var n))
  have ht {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ snd (snd (ρ n)) :=
    defTerm_snd (defTerm_snd (.var n))
  unfold Step Sub
  refine .and (.and (hle.app (defTerm_fst (.var 2)) (defTerm_fst (.var 1))) (.and
    (.ball' (.const hδ) (.imp (definable_isPoint hE hk hB hK ho ht (.var 0))
      (definable_isPoint hE hk hB hK ho ht (.var 0))))
    (.ball' (defTerm_sup (defTerm_fst (.var 2))) (.imp
      (.not (.mem' (.var 0) (defTerm_sup (defTerm_fst (.var 2)))))
        (definable_isPoint hE hk hB hK ho ht (.var 0)))))) (.and ?_ (.and
    (.ball' (.const h1) (.ball' (defTerm_prm (.var 0)) (.imp ?_ (.imp
      (hle.app (defTerm_fst (.var 3)) (.var 1)) (.and
        (S.definable_kept hK (.var 1) (defTerm_fst (.var 4)) ho ht (defTerm_snd (.var 0)))
        (S.definable_kept hK (.var 1) (defTerm_fst (.var 4)) ho ht
          (defTerm_snd (defTerm_apply hh (.var 0)))))))))
    (.imp (.mem' (.var 0) (.const S.marks_mem)) (.and
      (S.definable_marked hK ho ht (defTerm_fst (.var 0)))
      (S.definable_marked hK ho ht (defTerm_fst (defTerm_apply hh (.var 0))))))))
  · zfdef [hle, definable_fst]
    exact fun _ ↦ fst_mem
  · zfdef

private theorem stages_mem (hK : K ∈ V) : stages V E Z k B K ∈ V := by
  have h : Definable1 V fun x ↦ fst x ∈ K ∧ Usable V E k B K (fst (snd x)) :=
    .and (.mem' (defTerm_fst (.var 0)) (.const hK))
      ((definable_usable S.rels_mem S.list_mem S.seq_mem hK).app (defTerm_fst (defTerm_snd
        (.var 0))))
  exact sep_mem_of_definable h (prod_mem S.jconds_mem (prod_mem reals_mem
    (indices_mem S.rels_mem hK)))

end Definability

end JointSetting

/-! ### One step -/

namespace Tame

variable (S : Tame V E Z k B)

include S

/-- The restriction of a promise `f` to the ultrafilters of a stronger condition is kept after
passing to a smaller usable set and a larger index. -/
private theorem exists_kept_step {σ : ZFSet.{u} → ZFSet.{u}} (hK : Model V θ K)
    (hP : jconds V E Z k B ∈ K) (hσ : Side V E k B K σ) (hK' : Model V θ K')
    (hP' : jconds V E Z k B ∈ K') (hδ : Model.height V K = Model.height V K')
    (hOr : O ∈ reals V) (hO : Usable V E k B K O) (ht : t ∈ indices V E K)
    (hR : R ∈ E) (hRK : R ∈ K) (hq : q ∈ jconds V E Z k B) (hqK : q ∈ K')
    (hqu : JLe k B q u) (hf : ZFSet.pair (σ R) f ∈ prm u) :
    ∃ O' ∈ reals V, Usable V E k B K O' ∧ ∃ t' ∈ indices V E K, Sub V E k B K O' t' O t ∧
      Kept V E k B K u q O' t' f := by
  obtain ⟨hKp, -⟩ := S.params_mem hK hP
  obtain ⟨hKp', hZ⟩ := S.params_mem hK' hP'
  have hg := hqu.2.2.2.2 _ hf
  rw [fst_pair, snd_pair] at hg
  obtain ⟨-, hs, hc⟩ := S.mem_prm hq
  have hgK := hK'.countable_subset (parts_mem hK' hq hqK).2.2.2.2.2 hc hg
  obtain ⟨hR', hfV, -, hfp⟩ := mem_jproms.mp (hs hg)
  obtain ⟨hRK', hfK⟩ := hK'.unpair hgK
  obtain ⟨O', hO', hu, t', ht', h1, h2⟩ := S.refine_promise hKp hσ hOr hO ht hR hRK hfV
    (hδ ▸ S.exists_bound_model hKp' hZ hR' hRK' hfK hfp)
  refine ⟨O', hO', hu, t', ht', fun η _ h ↦ h1 η h, h2.mono fun _ W _ hW h ↦ ?_⟩
  exact ⟨(pair_mem_restr.mp hW).1, (pair_mem_restr.mp hW).2, fun η _ h' ↦ h η h'⟩

private theorem exists_marked_step {σ : ZFSet.{u} → ZFSet.{u}} (hK : ParModel V θ K E k B)
    (hσ : Side V E k B K σ) (hOr : O ∈ reals V) (hO : Usable V E k B K O) (hR : R ∈ E)
    (hRK : R ∈ K) : ∃ O' ∈ reals V, Usable V E k B K O' ∧ Sub V E k B K O' t O t ∧
      Marked V E k B K O' t (σ R) := by
  obtain ⟨O', hO', hu, h1, G, hG, b, hb, h2, h3, h4⟩ := S.refine_mark hK hσ hOr hO hR hRK (t := t)
  exact ⟨O', hO', hu, fun η _ h ↦ h1 η h, G, hG, b, hb, h2, h3, fun η _ h ↦ h4 η h⟩

private theorem exists_step (H : IsoPair V θ K₁ K₂ h) (hP : jconds V E Z k B ∈ K₁)
    (hh : apply h (jconds V E Z k B) = jconds V E Z k B) (hL : S.poset.le ∈ K₁)
    (hhL : apply h S.poset.le = S.poset.le) (hz : z ∈ K₁) (hx : x ∈ stages V E Z k B K₁) :
    ∃ y ∈ stages V E Z k B K₁, Step V E Z k B K₁ h z x y := by
  obtain ⟨p, -, w, hw, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hx).1
  obtain ⟨O, -, t, -, rfl⟩ := ZFSet.mem_prod.mp hw
  obtain ⟨⟨hp, hO, ht⟩, hpK, hOu⟩ := mem_stages.mp hx
  have hK := H.model₁
  have hP₂ : jconds V E Z k B ∈ K₂ := hh ▸ H.image hP
  obtain ⟨hKp, -⟩ := S.params_mem hK hP
  have hside := S.side_map H hP hh
  -- the dense set
  obtain ⟨q, hq, hqK, hqp, hqO, hqd⟩ : ∃ q ∈ jconds V E Z k B, q ∈ K₁ ∧ JLe k B q p ∧
      (∀ η ∈ sup q, η ∉ sup p → IsPoint V E k B K₁ O t η) ∧ ((z ⊆ jconds V E Z k B ∧
        ∀ a ∈ jconds V E Z k B, ∃ b ∈ z, JLe k B b a) → q ∈ z) := by
    by_cases hD : z ⊆ jconds V E Z k B ∧ ∀ a ∈ jconds V E Z k B, ∃ b ∈ z, JLe k B b a
    · obtain ⟨q, hq, hqK, hqp, hqO⟩ :=
        S.exists_dense_step hK hP hL hp hpK hz hD.1 hD.2 hOu ht
      exact ⟨q, hD.1 hq, hqK, hqp, hqO, fun _ ↦ hq⟩
    · exact ⟨p, hp, hpK, S.jle_refl hp, fun _ h h' ↦ (h' h).elim, fun h ↦ (hD h).elim⟩
  -- the promise and its image
  obtain ⟨O₁, hO₁, hO₁u, t₁, ht₁, hs₁, hk₁⟩ : ∃ O' ∈ reals V, Usable V E k B K₁ O' ∧
      ∃ t' ∈ indices V E K₁, Sub V E k B K₁ O' t' O t ∧ ∀ u ∈ jconds V E Z k B, ∀ g ∈ prm u,
        z = ZFSet.pair u g → JLe k B p u → Kept V E k B K₁ u q O' t' (snd g) ∧
          Kept V E k B K₁ u q O' t' (snd (apply h g)) := by
    by_cases hf : ∃ u ∈ jconds V E Z k B, ∃ g ∈ prm u, z = ZFSet.pair u g ∧ JLe k B p u
    swap
    · push Not at hf
      exact ⟨O, hO, hOu, t, ht, fun _ _ h ↦ h, fun u hu g hg he hpu ↦ (hf u hu g hg he hpu).elim⟩
    obtain ⟨u, hu, g, hg, rfl, hpu⟩ := hf
    obtain ⟨huK, hgK⟩ := hK.unpair hz
    have hqu := S.jle_trans hu hp hqp hpu
    obtain ⟨R, f, rfl, hR, hfV, -⟩ := exists_of_mem_jproms ((S.mem_prm hu).2.1 hg)
    obtain ⟨hRK, hfK⟩ := hK.unpair hgK
    obtain ⟨O₁, hO₁, hO₁u, t₁, ht₁, hs₁, hk₁⟩ := S.exists_kept_step hK hP .id hK hP rfl hO hOu ht
      hR hRK hq hqK hqu hg
    obtain ⟨hu', hus, -, -, hup, -⟩ := JointSetting.map_cond H hP hh hu huK
    obtain ⟨hq', hqs, -⟩ := JointSetting.map_cond H hP hh hq hqK
    have hgu : ZFSet.pair (apply h R) (apply h f) ∈ prm (apply h u) := by
      rw [hup, ← H.map_pair hRK hfK]
      exact (H.mem_iff hgK (parts_mem hK hu huK).2.2.2.2.2).mp hg
    obtain ⟨O₂, hO₂, hO₂u, t₂, ht₂, hs₂, hk₂⟩ := S.exists_kept_step hK hP hside H.model₂ hP₂
      H.height_eq hO₁ hO₁u ht₁ hR hRK hq' (H.image hqK) (S.map_le H hL hhL hu huK hq hqK hqu) hgu
    refine ⟨O₂, hO₂, hO₂u, t₂, ht₂, fun η hη h ↦ hs₁ η hη (hs₂ η hη h), fun u' _ g' _ he _ ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [H.map_pair hRK hfK, snd_pair, snd_pair]
    refine ⟨hk₁.mono hs₂, ?_⟩
    unfold Kept at hk₂ ⊢
    rwa [hqs, hus] at hk₂
  -- the mark and its image
  obtain ⟨O₂, hO₂, hO₂u, hs₂, hk₂⟩ : ∃ O' ∈ reals V, Usable V E k B K₁ O' ∧
      Sub V E k B K₁ O' t₁ O₁ t₁ ∧ (z ∈ marks V E Z → Marked V E k B K₁ O' t₁ (fst z) ∧
        Marked V E k B K₁ O' t₁ (fst (apply h z))) := by
    by_cases hm : z ∈ marks V E Z
    swap
    · exact ⟨O₁, hO₁, hO₁u, fun _ _ h ↦ h, fun h ↦ (hm h).elim⟩
    obtain ⟨R, hR, s, -, y, -, rfl⟩ := exists_of_mem_marks hm
    obtain ⟨hRK, hsK⟩ := hK.unpair hz
    obtain ⟨O₂, hO₂, hO₂u, hs₂, hk₂⟩ := S.exists_marked_step hKp .id hO₁ hO₁u hR hRK (t := t₁)
    obtain ⟨O₃, hO₃, hO₃u, hs₃, hk₃⟩ := S.exists_marked_step hKp hside hO₂ hO₂u hR hRK (t := t₁)
    refine ⟨O₃, hO₃, hO₃u, fun η hη h ↦ hs₂ η hη (hs₃ η hη h), fun _ ↦ ?_⟩
    rw [H.map_pair hRK hsK, fst_pair, fst_pair]
    exact ⟨hk₂.mono hs₃, hk₃⟩
  refine ⟨_, mem_stages.mpr ⟨⟨hq, hO₂, ht₁⟩, hqK, hO₂u⟩, ?_⟩
  simp only [Step, fst_pair, snd_pair]
  exact ⟨⟨hqp, fun η hη h ↦ hs₁ η hη (hs₂ η hη h), hqO⟩, fun h ↦ ⟨q, hqd h, hqK, S.jle_refl hq⟩,
    fun u hu g hg he hpu ↦ (hk₁ u hu g hg he hpu).imp (·.mono hs₂) (·.mono hs₂), hk₂⟩

/-! ### The lower bound -/

/-- The mark `m` is respected by the ultrafilters in `s`, with an ordinal `γ`. -/
private def Respected (V : Set ZFSet.{u}) [TransitiveModel V] (k B s m γ : ZFSet.{u}) : Prop :=
  ∃ W ∈ reals V, ∃ b ∈ reals V, Far (fst m) W b ∧ (∀ ξ ∈ s, ξ ∉ fst (snd m) → In k ξ W) ∧
    AlmostSubset (apply B γ) b

/-- If all members of `s` are ultrafilters of a condition with the mark `m` or ultrafilters of an
index which respects `m`, then `m` is respected by `s`. -/
private theorem exists_respected {s : ZFSet.{u}} (hp : p ∈ jconds V E Z k B) (hm : m ∈ mar p)
    (hk : Marked V E k B K O t (fst m))
    (hs : ∀ ξ ∈ s, ξ ∉ sup p → IsPoint V E k B K O t ξ) :
    ∃ γ ∈ aleph1In V, Respected V k B s m γ := by
  obtain ⟨-, hγ₁, -, -, hca⟩ := mem_jconds hp
  obtain ⟨W₁, hW₁, b₁, hb₁, h2, h3, h4⟩ := hca m hm
  obtain ⟨W₂, hW₂, b₂, hb₂, h5, ⟨γ₂, hγ₂, h6⟩, h7⟩ := hk
  obtain ⟨R, hR, x, -, y, -, rfl⟩ := exists_of_mem_marks ((S.mem_mar hp).2.1 hm)
  rw [fst_pair] at h2 h5
  have T := (S.setting R hR).toFarRel
  have hi := inter_reals hb₁ hb₂
  obtain ⟨γ, hγ, hγ1, hγ2⟩ := exists_max hγ₁ hγ₂
  have hBγ := sub_omega (S.seq_reals hγ)
  refine ⟨γ, hγ, _, union_reals hW₁ hW₂, _, hi, ?_, fun ξ hξ hn ↦ ?_,
    ((S.seq_le hγ hγ1 hγ₁).trans h4 hBγ).inter ((S.seq_le hγ hγ2 hγ₂).trans h6 hBγ) hBγ⟩
  · rw [fst_pair]
    exact T.union hW₁ hW₂ hi (T.mono_right hW₁ hi hb₁ (fun _ h ↦ (ZFSet.mem_inter.mp h).1) h2)
      (T.mono_right hW₂ hi hb₂ (fun _ h ↦ (ZFSet.mem_inter.mp h).2) h5)
  · by_cases h : ξ ∈ sup p
    · exact S.up (h3 ξ h hn) (union_reals hW₁ hW₂)
        (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
    · have h8 := hs ξ hξ h
      exact S.up (h7 ξ h8.1 h8) (union_reals hW₁ hW₂)
        (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h))

/-- One ordinal suffices for countably many marks. -/
private theorem exists_marksApart {s M δ : ZFSet.{u}} (hs : s ∈ V) (hM : M ∈ V)
    (hMc : IsCountableIn V M) (hδ : δ ∈ aleph1In V)
    (h : ∀ m ∈ M, ∃ γ ∈ aleph1In V, Respected V k B s m γ) :
    ∃ β ∈ aleph1In V, δ ⊆ β ∧ MarksApart V k B s β M := by
  obtain ⟨γ₀, hγ₀, hγb⟩ := exists_countable_bound hM hMc (R := Respected V k B s) (by
    unfold Respected Far In
    exact .bex' (.const reals_mem) (.bex' (.const reals_mem) (.and (.mem' (.pair (.var 1) (.var 0))
      (defTerm_fst (.var 2))) (.and (.ball' (.const hs) (.imp (.not (.mem' (.var 0)
        (defTerm_fst (defTerm_snd (.var 3))))) (.mem' (.pair (.var 0) (.var 2))
          (.const S.list_mem)))) (definable2_almostSubset.app (defTerm_apply S.seq_mem (.var 3))
            (.var 0)))))) h
  obtain ⟨β, hβ, hδβ, hγβ⟩ := exists_max hδ hγ₀
  refine ⟨β, hβ, hδβ, fun m hm ↦ ?_⟩
  obtain ⟨γ, hγ, W, hW, b, hb, h2, h3, h4⟩ := hγb m hm
  have hγ1 := isOrdinal_aleph1In.isTransitive _ hγ₀ hγ
  have hγs : γ ⊆ β := (isOrdinal_aleph1In.mem hβ).isTransitive _ (hγβ hγ)
  exact ⟨W, hW, b, hb, h2, h3, (S.seq_le hβ hγs hγ1).trans h4 (sub_omega (S.seq_reals hβ))⟩

/-- For countable sets `A` and `C` the model contains a countable set of promises which contains
all restrictions of promises in `C` to `s` relative to conditions in `A`. -/
private theorem exists_restrictions {s A C : ZFSet.{u}} (hs : s ∈ V) (hA : A ∈ V)
    (hAc : IsCountableIn V A) (hC : C ∈ V) (hCc : IsCountableIn V C) :
    ∃ Φ ∈ ctbl V (jproms V E k B), ∀ p ∈ A, ∀ R f, ZFSet.pair R f ∈ C →
      ZFSet.pair R (restr k f s (sup p)) ∈ jproms V E k B →
        ZFSet.pair R (restr k f s (sup p)) ∈ Φ := by
  have hkV := S.list_mem
  have hAC := prod_mem hA hC
  let r (a : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.pair (fst (snd a)) (restr k (snd (snd a)) s (sup (fst a)))
  have hr {a} (ha : a ∈ V) : restr k (snd (snd a)) s (sup (fst a)) ∈ V :=
    restr_mem hkV (snd_mem (snd_mem ha)) hs (sup_mem (fst_mem ha))
  let Φ := ZFSet.sep (fun g ↦ ∃ a ∈ ZFSet.prod A C, g = r a) (jproms V E k B)
  have hres : Definable2 V fun a g : ZFSet.{u} ↦ g = r a := by
    have h : Definable2 V fun a g : ZFSet.{u} ↦ ∃ x ∈ V,
        x = restr k (snd (snd a)) s (sup (fst a)) ∧ ∃ R ∈ V, R = fst (snd a) ∧
          g = ZFSet.pair R x :=
      .ex' (.and (definable_restr hkV (.var 0) (defTerm_snd (defTerm_snd (.var 1))) (.const hs)
        (defTerm_sup (defTerm_fst (.var 1)))) (.ex' (.and
          (definable_fst.app (.var 0) (defTerm_snd (.var 2))) (by zfdef))))
    refine h.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, hr (hρ 0), rfl, _, fst_mem (snd_mem (hρ 0)),
      rfl, h⟩⟩
    rintro ⟨_, -, rfl, _, -, rfl, h⟩
    exact h
  have hΦV : Φ ∈ V := sep_mem_of_definable (by zfdef [hres]) S.jproms_mem
  have hΦc : IsCountableIn V Φ := by
    obtain ⟨Y, hY, hYc, hYm⟩ := NoNewReals.exists_countable_image hres hAC
      (isCountableIn_prod hA hC hAc hCc) fun a ha ↦ ⟨_, ⟨pair_mem
        (fst_mem (snd_mem (trans hAC ha))) (hr (trans hAC ha)), rfl⟩, fun y hy ↦ hy.2⟩
    exact isCountableIn_of_subset hΦV hY (fun g hg ↦ (hYm g).mpr ⟨trans hΦV hg,
      (ZFSet.mem_sep.mp hg).2⟩) hYc
  refine ⟨Φ, (mem_ctbl S.jproms_mem).mpr ⟨hΦV, ZFSet.sep_subset, hΦc⟩, fun p hp R f hf h ↦
    ZFSet.mem_sep.mpr ⟨h, ZFSet.pair p (ZFSet.pair R f), ZFSet.pair_mem_prod.mpr ⟨hp, hf⟩, ?_⟩⟩
  simp only [r, fst_pair, snd_pair]

/-- **Total properness together with the isomorphism condition.** Below each condition `p` of `K₁`
there is a condition which is below a member of each dense set of `K₁` and below its image. -/
theorem exists_master (H : IsoPair V θ K₁ K₂ h) (hP : jconds V E Z k B ∈ K₁)
    (hh : apply h (jconds V E Z k B) = jconds V E Z k B) (hL : S.poset.le ∈ K₁)
    (hhL : apply h S.poset.le = S.poset.le) (hp : p ∈ jconds V E Z k B) (hpK : p ∈ K₁) :
    ∃ q, S.poset.Le q p ∧ ∀ D ∈ K₁, D ⊆ jconds V E Z k B → S.poset.IsDense D →
      ∃ r ∈ D, r ∈ K₁ ∧ S.poset.Le q r ∧ S.poset.Le q (apply h r) := by
  have hK := H.model₁
  have hKV := H.left.1
  have hKV' := H.right.1
  have h1 := aleph1In_mem (M := V)
  obtain ⟨hKp, -⟩ := S.params_mem hK hP
  have hδ1 := hK.height_mem
  set δ := Model.height V K₁ with hδ
  have hδV := trans h1 hδ1
  obtain ⟨t₀, ht₀⟩ := hKp.exists_index S.rels_nonempty
  obtain ⟨F, hFV, -, s, v, hran, hsA, hs0, hsR, hv⟩ := exists_run (S.stages_mem hKV)
    (mem_stages.mpr ⟨⟨hp, omega_reals, ht₀⟩, hpK, S.usable_omega hKp⟩) hKV H.left.2.1 hpK
    (S.definable_step hKV H.map_mem) fun z hz x hx ↦ S.exists_step H hP hh hL hhL hz hx
  -- the components of the run
  have hc (n) : ∃ p O t, s n = ZFSet.pair p (ZFSet.pair O t) ∧ p ∈ jconds V E Z k B ∧ p ∈ K₁ := by
    obtain ⟨p, -, w, hw, he⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp (hsA n)).1
    obtain ⟨O, -, t, -, rfl⟩ := ZFSet.mem_prod.mp hw
    obtain ⟨⟨hp, -⟩, hpK, -⟩ := mem_stages.mp (he ▸ hsA n)
    exact ⟨p, O, t, he, hp, hpK⟩
  choose P O t hs hPc hPK using hc
  have hstep (n) := hsR n
  simp only [Step, hs, fst_pair, snd_pair] at hstep
  obtain ⟨hP0, -⟩ := ZFSet.pair_inj.mp ((hs 0).symm.trans hs0)
  have hle {m n : ℕ} (hmn : m ≤ n) : JLe k B (P n) (P m) := by
    induction n, hmn using Nat.le_induction with
    | base => exact S.jle_refl (hPc m)
    | succ n _ ih => exact S.jle_trans (hPc m) (hPc n) (hstep n).1.1 ih
  have hOs {m n : ℕ} (hmn : m ≤ n) : Sub V E k B K₁ (O n) (t n) (O m) (t m) := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ _ h ↦ h
    | succ n _ ih => exact fun η hη h ↦ ih η hη ((hstep n).1.2.1 η hη h)
  have hnew {m n : ℕ} (hmn : m ≤ n) :
      ∀ η ∈ sup (P n), η ∉ sup (P m) → IsPoint V E k B K₁ (O m) (t m) η := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h h' ↦ (h' h).elim
    | succ n hmn ih =>
      intro η hη hm
      by_cases hn : η ∈ sup (P n)
      · exact ih η hn hm
      · have h := (hstep n).1.2.2 η hη hn
        exact hOs hmn η h.1 h
  have hcm (n) := mem_jconds (hPc n)
  have hcs (n) := JointSetting.mem_supps (V := V) (hPc n)
  have hcM (n) := S.mem_mar (hPc n)
  have hcp (n) := S.mem_prm (hPc n)
  have hmod (n) := (parts_mem hK (hPc n) (hPK n)).2
  have hmarK (n) : mar (P n) ⊆ K₁ := hK.countable_subset (hmod n).2.2.2.1 (hcM n).2.2
  have hprmK (n) : prm (P n) ⊆ K₁ := hK.countable_subset (hmod n).2.2.2.2 (hcp n).2.2
  have hhtδ (n) : ht (P n) ⊆ δ := (isOrdinal_aleph1In.mem hδ1).isTransitive _
    (ZFSet.mem_inter.mpr ⟨(hmod n).2.2.1, (hcm n).2.1⟩)
  have hmap (n) := JointSetting.map_cond (V := V) H hP hh (hPc n) (hPK n)
  -- the ultrafilters of the lower bound
  let s' := ZFSet.sep (fun ξ ↦ ∃ x ∈ ran F, ξ ∈ sup (fst x)) (aleph1In V)
  have hFr := ran_mem hFV
  have hs'V : s' ∈ V := sep_mem_of_definable (by
    zfdef [definable_sup, definable_fst] <;>
      first | exact fun _ ↦ sup_mem | exact fun _ ↦ fst_mem) h1
  have hs' {ξ} : ξ ∈ s' ↔ ∃ n, ξ ∈ sup (P n) := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, h⟩
      obtain ⟨n, rfl⟩ := (hran x).mp hx
      rw [hs, fst_pair] at h
      exact ⟨n, h⟩
    · rintro ⟨n, h⟩
      refine ⟨(hcs n).2.1 h, s n, (hran _).mpr ⟨n, rfl⟩, ?_⟩
      rwa [hs, fst_pair]
  have hs'c : IsCountableIn V s' := isCountableIn_of_subset hs'V hδV (fun ξ hξ ↦ by
    obtain ⟨n, h⟩ := hs'.mp hξ
    exact ZFSet.mem_inter.mpr ⟨hK.countable_subset (hmod n).2.1 (hcs n).2.2 h, (hcs n).2.1 h⟩)
      (isCountableIn_of_mem_aleph1In hδ1)
  have hs'n (n) {ξ} (hξ : ξ ∈ s') (hn : ξ ∉ sup (P n)) :
      IsPoint V E k B K₁ (O n) (t n) ξ ∧ In k ξ (apply B (ht (P n))) := by
    obtain ⟨m, hm⟩ := hs'.mp hξ
    have hm' := (hle (le_max_left m n)).1 hm
    exact ⟨hnew (le_max_right m n) ξ hm' hn, (hle (le_max_right m n)).2.2.1 ξ hm' hn⟩
  have hUV : K₁ ∪ K₂ ∈ V := union_mem hKV hKV'
  have hUc := isCountableIn_union hKV hKV' H.left.2.1 H.right.2.1
  -- the marks of the lower bound
  let M := ZFSet.sep (fun m ↦ ∃ x ∈ ran F, ∃ m' ∈ mar (fst x), m = m' ∨ m = apply h m')
    (marks V E Z)
  have hMd : Definable1 V fun m ↦ ∃ x ∈ ran F, ∃ m' ∈ mar (fst x), m = m' ∨ m = apply h m' :=
    .bex' (.const hFr) (.bex' (defTerm_mar (defTerm_fst (.var 0))) (.or (by zfdef)
      ((definable_apply H.map_mem).app (.var 2) (.var 0))))
  have hMV : M ∈ V := sep_mem_of_definable hMd S.marks_mem
  have hM {m} : m ∈ M ↔ m ∈ marks V E Z ∧ ∃ n, ∃ m' ∈ mar (P n), m = m' ∨ m = apply h m' := by
    rw [ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨x, hx, h⟩
      obtain ⟨n, rfl⟩ := (hran x).mp hx
      rw [hs, fst_pair] at h
      exact ⟨n, h⟩
    · rintro ⟨n, h⟩
      refine ⟨s n, (hran _).mpr ⟨n, rfl⟩, ?_⟩
      rwa [hs, fst_pair]
  have hMc : IsCountableIn V M := isCountableIn_of_subset hMV hUV (fun m hm ↦ by
    obtain ⟨-, n, m', hm', rfl | rfl⟩ := hM.mp hm
    exacts [ZFSet.mem_union.mpr (.inl (hmarK n hm')),
      ZFSet.mem_union.mpr (.inr (H.image (hmarK n hm')))]) hUc
  have hMa : ∀ m ∈ M, ∃ γ ∈ aleph1In V, Respected V k B s' m γ := fun m hm ↦ by
    obtain ⟨-, n, m', hm', hmm⟩ := hM.mp hm
    obtain ⟨j, hnj, hvj⟩ := hv m' (hmarK n hm') n
    have hk := (hstep j).2.2.2 (hvj ▸ (hcM n).2.1 hm')
    rw [hvj] at hk
    have hm₁ := (hle (hnj.le.trans j.le_succ)).2.2.2.1 hm'
    obtain ⟨c, hcc, hcs', hcm', hck⟩ : ∃ c ∈ jconds V E Z k B, sup c = sup (P (j + 1)) ∧
        m ∈ mar c ∧ Marked V E k B K₁ (O (j + 1)) (t (j + 1)) (fst m) := by
      rcases hmm with rfl | rfl
      · exact ⟨_, hPc (j + 1), rfl, hm₁, hk.1⟩
      · obtain ⟨h2, h3, -, h4, -⟩ := hmap (j + 1)
        exact ⟨_, h2, h3, h4 ▸ (H.mem_iff (hmarK _ hm₁) (hmod _).2.2.2.1).mp hm₁, hk.2⟩
    exact S.exists_respected hcc hcm' hck fun ξ hξ hn ↦ (hs'n (j + 1) hξ (hcs' ▸ hn)).1
  -- the promises of the lower bound
  obtain ⟨Φ, hΦ, hΦm⟩ := S.exists_restrictions hs'V hKV H.left.2.1 hUV hUc
  have hkey (n) {g g'} (hg : g ∈ prm (P n)) (hg' : g' = g ∨ g' = apply h g)
      (hgp : g' ∈ jproms V E k B) :
      ZFSet.pair (fst g') (restr k (snd g') s' (sup (P n))) ∈ Φ := by
    have hgK := hprmK n hg
    have hg'K : g' ∈ K₁ ∪ K₂ := by
      rcases hg' with rfl | rfl
      exacts [ZFSet.mem_union.mpr (.inl hgK), ZFSet.mem_union.mpr (.inr (H.image hgK))]
    obtain ⟨m, hnm, hvm⟩ := hv _ (hK.pair (hPK n) hgK) n
    have hk := (hstep m).2.2.1 (P n) (hPc n) g hg hvm (hle hnm.le)
    have hk' : Kept V E k B K₁ (P n) (P (m + 1)) (O (m + 1)) (t (m + 1)) (snd g') := by
      rcases hg' with rfl | rfl
      exacts [hk.1, hk.2]
    obtain ⟨R, f, rfl, hR, h2, h3, h4⟩ := exists_of_mem_jproms hgp
    rw [snd_pair] at hk'
    rw [fst_pair, snd_pair]
    refine hΦm _ (hPK n) R f hg'K (mem_jproms.mpr ⟨hR, restr_mem S.list_mem h2 hs'V (hcs n).1,
      fun _ h ↦ h3 (restr_subset h), h4.mono restr_subset ?_⟩)
    refine Often.mono hk' fun α W hW hαW ⟨h5, h6⟩ ↦ ⟨pair_mem_restr.mpr ⟨hαW, fun ξ hξ hn ↦ ?_⟩,
      trivial⟩
    by_cases hξm : ξ ∈ sup (P (m + 1))
    · exact h5 ξ hξm hn
    · have h7 := (hs'n (m + 1) hξ hξm).1
      exact h6 ξ h7.1 h7
  -- the lower bound
  obtain ⟨β, hβ, hδβ, hMβ⟩ := S.exists_marksApart hs'V hMV hMc hδ1 hMa
  have hq : jcond V k B s' β M Φ ∈ jconds V E Z k B :=
    jcond_mem.mpr ⟨(mem_ctbl h1).mpr ⟨hs'V, ZFSet.sep_subset, hs'c⟩, hβ,
      (mem_ctbl S.marks_mem).mpr ⟨hMV, ZFSet.sep_subset, hMc⟩, hΦ, hMβ⟩
  have hqP (n) : JLe k B (jcond V k B s' β M Φ) (P n) ∧
      JLe k B (jcond V k B s' β M Φ) (apply h (P n)) := by
    have hsub : sup (P n) ⊆ s' := fun ξ hξ ↦ hs'.mpr ⟨n, hξ⟩
    have hht : ht (P n) ⊆ β := fun _ h ↦ hδβ (hhtδ n h)
    obtain ⟨h2, h3, h4, h5, h6, -⟩ := hmap n
    refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_, ?_⟩ <;>
      simp only [sup_jcond, ht_jcond, mar_jcond, prm_jcond, h3, h4]
    · exact hsub
    · exact hht
    · exact fun ξ hξ hn ↦ (hs'n n hξ hn).2
    · exact fun m hm ↦ hM.mpr ⟨(hcM n).2.1 hm, n, m, hm, .inl rfl⟩
    · exact fun g hg ↦ hkey n hg (.inl rfl) ((hcp n).2.1 hg)
    · exact hsub
    · exact hht
    · exact fun ξ hξ hn ↦ (hs'n n hξ hn).2
    · intro m hm
      have hmm := (S.mem_mar h2).2.1 hm
      rw [h5, H.mem_image (hmod n).2.2.2.1 (hcM n).2.2] at hm
      obtain ⟨m', hm', rfl⟩ := hm
      exact hM.mpr ⟨hmm, n, m', hm', .inr rfl⟩
    · intro g hg
      have hgp := (S.mem_prm h2).2.1 hg
      rw [h6, H.mem_image (hmod n).2.2.2.2 (hcp n).2.2] at hg
      obtain ⟨g', hg', rfl⟩ := hg
      exact hkey n hg' (.inr rfl) hgp
  refine ⟨_, S.le_iff.mpr ⟨hq, hp, hP0 ▸ (hqP 0).1⟩, fun D hD hDs hd ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hv D hD 0
  obtain ⟨r, hr, hrK, hle'⟩ := (hstep n).2.1 (hn ▸ ⟨hDs, fun a ha ↦ by
    obtain ⟨b, hb, h⟩ := hd a ha
    exact ⟨b, hb, (S.le_iff.mp h).2.2⟩⟩)
  rw [hn] at hr
  have hrc := hDs hr
  have hm := JointSetting.map_cond H hP hh hrc hrK
  exact ⟨r, hr, hrK, S.le_iff.mpr ⟨hq, hrc, S.jle_trans hrc (hPc _) (hqP (n + 1)).1 hle'⟩,
    S.le_iff.mpr ⟨hq, hm.1, S.jle_trans hm.1 (hmap (n + 1)).1 (hqP (n + 1)).2
      (S.map_le H hL hhL hrc hrK (hPc _) (hPK _) hle')⟩⟩

/-- **The poset is totally proper.** -/
theorem totallyProper : RowHitting.TotallyProper V S.poset := by
  intro θ hθ hr hl _ N hN hP hL p hp hpN
  obtain ⟨i, I, hI⟩ := IsoPair.refl hθ hr hl hN
  obtain ⟨q, hq, h⟩ := S.exists_master I hP (hI _ hP) hL (hI _ hL) hp hpN
  exact ⟨q, hq, fun D hD hDs hd ↦
    let ⟨r, h1, h2, h3, _⟩ := h D hD hDs hd
    ⟨r, h1, h2, h3⟩⟩

/-- **The poset satisfies the isomorphism condition.** -/
theorem isPicIn : IsPicIn V S.poset := by
  intro θ K₁ K₂ h H _ hP hL hhP hhL p hp hpK
  obtain ⟨q, hq, hD⟩ := S.exists_master H hP hhP hL hhL hp hpK
  let F : Set ZFSet.{u} := {r | S.poset.Le q r ∧ S.poset.Le q (apply h r)}
  have hF (D) (hDK : D ∈ K₁) (hs : D ⊆ S.poset.P) (hd : S.poset.IsDense D) :
      ∃ p ∈ F, p ∈ D ∧ p ∈ K₁ :=
    let ⟨r, h1, h2, h3, h4⟩ := hD D hDK hs hd
    ⟨r, ⟨h3, h4⟩, h1, h2⟩
  exact ⟨q, hq, generic_of_filter hq.mem_left hF fun _ h ↦ h.1,
    moves_of_filter H hP hL hhL hF (fun _ h ↦ h.1) fun _ h ↦ h.2⟩

end Tame

end TopologyByExample.Forcing.FarRelationRows.Joint

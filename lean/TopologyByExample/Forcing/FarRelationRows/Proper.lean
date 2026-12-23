/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
public import TopologyByExample.Forcing.TreePoset.Iso
public import TopologyByExample.Forcing.FarRelationRows.Dense
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# The poset for a relation of being far is totally proper

Let `K` be a countable elementary submodel with `δ = K ∩ ω₁`. We build a decreasing sequence of
conditions `pₙ ∈ K` together with a decreasing sequence of sets `Oₙ` which are good below `δ`, such
that `pₙ₊₁` meets a given dense set and all its new ultrafilters contain `Oₙ`. For each promise `f`
of some `pₘ` we choose a later set `Oₙ₊₁` and a later condition such that uncountably many of the
sets in `f` which belong to all ultrafilters added so far almost contain the intersection of `Oₙ₊₁`
with a set of the decreasing sequence. All ultrafilters added afterwards contain this intersection.
So the sequence has a lower bound, and the poset is totally proper.

If `h` is an isomorphism of `K` with another submodel which fixes the poset, we treat the images of
the promises in the same construction. The lower bound is then also below all `h(pₙ)`, and the
poset satisfies Shelah's isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel TreePoset PPointLimit ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k B : ZFSet.{u}}
variable {C D K K₁ K₂ O O' W δ θ α β γ ζ η ξ f g h i p q r u x y z : ZFSet.{u}}

/-- For each countable `δ` some set is far from a set almost containing a late member of the
sequence, while its complement is far from a set which meets the first `δ` members. -/
@[expose] def Supplied (V : Set ZFSet.{u}) [TransitiveModel V] (R B : ZFSet.{u}) : Prop :=
  ∀ δ ∈ aleph1In V, ∃ W ∈ reals V, Good V R B δ W ∧ ∃ b ∈ reals V, Far R W b ∧
    ∃ γ ∈ aleph1In V, AlmostSubset (apply B γ) b

/-- Uncountably many sets in `f` belong to all ultrafilters in `q` but not in `u` and almost contain
the intersection of `C` with the set of the sequence given by `q`. -/
def Kept (V : Set ZFSet.{u}) [TransitiveModel V] (k B f q u C : ZFSet.{u}) : Prop :=
  Often V (fun W ↦ (∀ η ∈ sup q, η ∉ sup u → In k η W) ∧
    AlmostSubset (C ∩ apply B (ht q)) W) f

namespace Setting

variable (S : Setting V R k B)

include S

/-- The ordinal of a condition can be raised. -/
theorem raise (hp : p ∈ conds V R k B) (hβ : β ∈ aleph1In V) (h : ht p ⊆ β) :
    cond V R k B (sup p) β (pro p) ∈ conds V R k B ∧
      CondLe k B (cond V R k B (sup p) β (pro p)) p := by
  obtain ⟨h1, h2, h3, W, hW, b, hb, h4, h5, h6⟩ := mem_conds hp
  refine ⟨mk_mem.mpr ⟨h1, hβ, h3, W, hW, b, hb, h4, h5, (S.seq_le hβ h h2).trans h6
    (sub_omega (S.seq_reals hβ))⟩, by rw [sup_mk], by rwa [ht_mk], fun ξ hξ hn ↦ ?_,
      fun g hg ↦ ?_⟩
  · rw [sup_mk] at hξ
    exact (hn hξ).elim
  · rwa [sup_mk, pro_mk, restr_self]

/-- A promise can be kept with a smaller good set. -/
private theorem exists_kept (hC : Close V R k B) (hF : NoFree V R) (hK : Model V θ K)
    (h0 : ∅ ∈ Model.height V K) (hq : q ∈ conds V R k B) (hqK : q ∈ K) (hqu : CondLe k B q u)
    (hf : f ∈ pro u) (hO : O ∈ reals V) (hOg : Good V R B (Model.height V K) O) :
    ∃ O' ∈ reals V, O' ⊆ O ∧ Good V R B (Model.height V K) O' ∧ ∃ α ∈ Model.height V K,
      Often V (fun W ↦ (∀ η ∈ sup q, η ∉ sup u → In k η W) ∧
        AlmostSubset (O' ∩ apply B α) W) f := by
  have hg := hqu.2.2.2 f hf
  obtain ⟨-, hs, hc⟩ := (mem_ctbl S.proms_mem).mp (mem_conds hq).2.2.1
  have hgK := hK.countable_subset (pars_mem_model hK hq hqK).2.2.2.2 hc hg
  obtain ⟨β, hβ, h⟩ := S.exists_bound_model hC hK hq hqK (hs hg) hgK
  obtain ⟨O', hO', h1, h2, α, hα, h3⟩ := S.exists_shrink hF hK.height_mem h0
    (mem_proms.mp (hs hg)).1 hβ h hO hOg
  exact ⟨O', hO', h1, h2, α, hα, h3.mono fun α' W _ hW h ↦
    ⟨(pair_mem_restr.mp hW).1, (pair_mem_restr.mp hW).2, h⟩⟩

/-! ### Isomorphisms of submodels -/

omit S in
/-- An isomorphism which fixes the poset maps conditions to conditions and changes only the
promises. -/
private theorem map_cond (H : IsoPair V θ K₁ K₂ h) (hP : conds V R k B ∈ K₁)
    (hh : apply h (conds V R k B) = conds V R k B) (hp : p ∈ conds V R k B) (hpK : p ∈ K₁) :
    apply h p ∈ conds V R k B ∧ sup (apply h p) = sup p ∧ ht (apply h p) = ht p ∧
      pro (apply h p) = apply h (pro p) := by
  have h1 := hh ▸ (H.mem_iff hpK hP).mp hp
  obtain ⟨-, hpa, hs, hb, hf⟩ := pars_mem_model H.model₁ hp hpK
  obtain ⟨hc1, hc2, -, -⟩ := mem_conds hp
  have hfix {x} (hx : x ∈ aleph1In V) (hxK : x ∈ K₁) : apply h x = x :=
    H.fix hxK (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hx)
  have he : apply h p = ZFSet.pair (ZFSet.pair (apply h (sup p)) (ZFSet.pair (apply h (ht p))
      (apply h (pro p)))) (apply h (pars V R k B)) := by
    have hK := H.model₁
    conv_lhs => rw [eq_mk hp, cond]
    rw [H.map_pair (hK.pair hs (hK.pair hb hf)) hpa, H.map_pair hs (hK.pair hb hf),
      H.map_pair hb hf]
  obtain ⟨-, hs1, hsc⟩ := (mem_ctbl aleph1In_mem).mp hc1
  have hsK := H.model₁.countable_subset hs hsc
  refine ⟨h1, ?_, ?_, ?_⟩
  · rw [he, sup, fst_pair, fst_pair]
    ext x
    rw [H.mem_image hs hsc]
    constructor
    · rintro ⟨y, hy, rfl⟩
      rwa [hfix (hs1 hy) (hsK hy)]
    · exact fun hx ↦ ⟨x, hx, hfix (hs1 hx) (hsK hx)⟩
  · rw [he, ht, fst_pair, snd_pair, fst_pair, hfix hc2 hb]
  · rw [he, pro, fst_pair, snd_pair, snd_pair]

private theorem map_le (H : IsoPair V θ K₁ K₂ h) (hL : S.poset.le ∈ K₁)
    (hhL : apply h S.poset.le = S.poset.le) (hp : p ∈ conds V R k B) (hpK : p ∈ K₁)
    (hq : q ∈ conds V R k B) (hqK : q ∈ K₁) (hqp : CondLe k B q p) :
    CondLe k B (apply h q) (apply h p) := by
  have h1 := (H.mem_iff (H.model₁.pair hqK hpK) hL).mp (S.le_iff.mpr ⟨hq, hp, hqp⟩)
  rw [hhL, H.map_pair hqK hpK] at h1
  exact (S.le_iff.mp h1).2.2

/-! ### The fusion -/

/-- The stages of the construction: a condition of the submodel and a good set. -/
private def stages (V : Set ZFSet.{u}) [TransitiveModel V] (R k B K δ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p O ↦ p ∈ K ∧ Good V R B δ O) (conds V R k B) (reals V)

omit S in
private theorem mem_stages : ZFSet.pair p O ∈ stages V R k B K δ ↔
    p ∈ conds V R k B ∧ O ∈ reals V ∧ p ∈ K ∧ Good V R B δ O := pair_mem_sep

private theorem stages_mem (hK : K ∈ V) (hδ : δ ∈ V) : stages V R k B K δ ∈ V := by
  have hd : Definable2 V fun p O ↦ p ∈ K ∧ Good V R B δ O :=
    .and (.mem' (.var 0) (.const hK)) ((S.definable_good hδ).app (.var 1))
  exact pairSep_mem hd S.conds_mem reals_mem

/-- One step of the construction, for the element `z` of the submodel. -/
private def Step (V : Set ZFSet.{u}) [TransitiveModel V] (R k B K h z x y : ZFSet.{u}) : Prop :=
  (CondLe k B (fst y) (fst x) ∧ snd y ⊆ snd x ∧
    (∀ η ∈ sup (fst y), η ∉ sup (fst x) → In k η (snd x))) ∧
  ((z ⊆ conds V R k B ∧ ∀ a ∈ conds V R k B, ∃ b ∈ z, CondLe k B b a) →
    ∃ r ∈ z, r ∈ K ∧ CondLe k B (fst y) r) ∧
  ∀ u ∈ conds V R k B, ∀ f ∈ pro u, z = ZFSet.pair u f → CondLe k B (fst x) u →
    Kept V k B f (fst y) u (snd y) ∧ Kept V k B (apply h f) (fst y) u (snd y)

private theorem definable_kept : DefinablePred V fun ρ : ℕ → ZFSet.{u} ↦
    Kept V k B (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h1 := aleph1In_mem (M := V)
  have h2 := reals_mem (V := V)
  have h3 := S.filt_mem
  have h4 := S.seq_mem
  unfold Kept Often In
  zfdef [definable_sup, definable_ht, definable_apply h4, definable_inter,
    definable2_almostSubset] <;>
    first
    | exact fun _ ↦ sup_mem
    | exact fun _ ↦ ht_mem
    | exact fun _ ↦ apply_mem h4
    | exact fun _ h _ h' ↦ inter_mem h h'

private theorem definable_kept' {t₁ t₂ t₃ t₄ : (ℕ → ZFSet.{u}) → ZFSet.{u}} (h₁ : DefTerm V t₁)
    (h₂ : DefTerm V t₂) (h₃ : DefTerm V t₃) (h₄ : DefTerm V t₄) :
    DefinablePred V fun ρ ↦ Kept V k B (t₁ ρ) (t₂ ρ) (t₃ ρ) (t₄ ρ) := by
  have h : DefinablePred V fun ρ ↦ ∃ a ∈ V, a = t₁ ρ ∧ ∃ b ∈ V, b = t₂ ρ ∧ ∃ c ∈ V, c = t₃ ρ ∧
      ∃ d ∈ V, d = t₄ ρ ∧ Kept V k B a b c d :=
    .ex' (.and h₁.graph (.ex' (.and h₂.shift.graph (.ex' (.and h₃.shift.shift.graph
      (.ex' (.and h₄.shift.shift.shift.graph (S.definable_kept.reindex
        (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)))))))))
  refine h.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨_, -, rfl, _, -, rfl, _, -, rfl, _, -, rfl, h⟩
    exact h
  · exact fun h ↦ ⟨_, h₁.mem ρ hρ, rfl, _, h₂.mem ρ hρ, rfl, _, h₃.mem ρ hρ, rfl, _, h₄.mem ρ hρ,
      rfl, h⟩

private theorem definable_step (hK : K ∈ V) (hh : h ∈ V) : Definable3 V (Step V R k B K h) := by
  have h1 := S.conds_mem
  have h2 := S.filt_mem
  have hle := S.definable_condLe
  have hf {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ fst (ρ n) :=
    .app1 definable_fst (fun _ ↦ fst_mem) (.var n)
  have hs {n} : DefTerm V fun ρ : ℕ → ZFSet.{u} ↦ snd (ρ n) :=
    .app1 definable_snd (fun _ ↦ snd_mem) (.var n)
  refine .and ?_ (.and ?_ (.ball' (.const h1) (.ball' (defTerm_pro (.var 0)) (.imp ?_ (.imp ?_
    (.and (S.definable_kept' (.var 0) hf (.var 1) hs)
      (S.definable_kept' (defTerm_apply hh (.var 0)) hf (.var 1) hs)))))))
  · unfold In
    zfdef [hle, definable_fst, definable_snd, definable_sup] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem | exact fun _ ↦ sup_mem
  · zfdef [hle, definable_fst]
    exact fun _ ↦ fst_mem
  · zfdef
  · exact hle.app hf (.var 1)

private theorem exists_step (hCH : CHIn V) (hC : Close V R k B) (hF : NoFree V R)
    (H : IsoPair V θ K₁ K₂ h) (hP : conds V R k B ∈ K₁)
    (hh : apply h (conds V R k B) = conds V R k B) (hL : S.poset.le ∈ K₁)
    (hhL : apply h S.poset.le = S.poset.le) (h0 : ∅ ∈ Model.height V K₁) (hz : z ∈ K₁)
    (hx : x ∈ stages V R k B K₁ (Model.height V K₁)) :
    ∃ y ∈ stages V R k B K₁ (Model.height V K₁), Step V R k B K₁ h z x y := by
  obtain ⟨p, hp, O, hO, rfl, hpK, hOg⟩ := ZFSet.mem_pairSep.mp hx
  have hK := H.model₁
  set δ := Model.height V K₁ with hδ
  have hδo : ZFSet.IsOrdinal δ := isOrdinal_aleph1In.mem hK.height_mem
  -- the dense set
  obtain ⟨q, hq, hqK, hqp, hqO, hqd⟩ : ∃ q ∈ conds V R k B, q ∈ K₁ ∧ CondLe k B q p ∧
      (∀ η ∈ sup q, η ∉ sup p → In k η O) ∧ ((z ⊆ conds V R k B ∧ ∀ a ∈ conds V R k B, ∃ b ∈ z,
        CondLe k B b a) → q ∈ z) := by
    by_cases hD : z ⊆ conds V R k B ∧ ∀ a ∈ conds V R k B, ∃ b ∈ z, CondLe k B b a
    · obtain ⟨q, hq, hqK, hqp, hqO⟩ :=
        S.exists_dense_step hCH hK hL hp hpK hz hD.1 hD.2 h0 hO hOg
      exact ⟨q, hD.1 hq, hqK, hqp, hqO, fun _ ↦ hq⟩
    · exact ⟨p, hp, hpK, .refl, fun _ h h' ↦ (h' h).elim, fun h ↦ (hD h).elim⟩
  obtain ⟨-, hpa, hsK, hbK, hfK⟩ := pars_mem_model hK hq hqK
  by_cases hf : ∃ u ∈ conds V R k B, ∃ f ∈ pro u, z = ZFSet.pair u f ∧ CondLe k B p u
  swap
  · push Not at hf
    refine ⟨_, mem_stages.mpr ⟨hq, hO, hqK, hOg⟩, ?_, fun h ↦ ?_, fun u hu f hf' he hpu ↦ ?_⟩
    · simp only [fst_pair, snd_pair]
      exact ⟨hqp, fun _ h ↦ h, hqO⟩
    · rw [fst_pair]
      exact ⟨q, hqd h, hqK, .refl⟩
    · rw [fst_pair] at hpu
      exact (hf u hu f hf' he hpu).elim
  obtain ⟨u, hu, f, hf, rfl, hpu⟩ := hf
  obtain ⟨huK, hfuK⟩ := hK.unpair hz
  have hqu := S.condLe_trans hu hp hqp hpu
  obtain ⟨O₁, hO₁, hO₁O, hO₁g, α₁, hα₁, hof₁⟩ := S.exists_kept hC hF hK h0 hq hqK hqu hf hO hOg
  -- the image of the promise
  obtain ⟨hu', hus, -, hup⟩ := map_cond H hP hh hu huK
  obtain ⟨hq', hqs, -, -⟩ := map_cond H hP hh hq hqK
  have hfu : apply h f ∈ pro (apply h u) :=
    hup ▸ (H.mem_iff hfuK (pars_mem_model hK hu huK).2.2.2.2).mp hf
  have hh' : δ = Model.height V K₂ := H.height_eq
  obtain ⟨O₂, hO₂, hO₂O, hO₂g, α₂, hα₂, hof₂⟩ := S.exists_kept hC hF H.model₂ (hh' ▸ h0) hq'
    (H.image hqK) (S.map_le H hL hhL hu huK hq hqK hqu) hfu hO₁ (hh' ▸ hO₁g)
  rw [hqs, hus] at hof₂
  rw [← hh'] at hO₂g hα₂
  -- the new ordinal
  have hβ₀ : ht q ∈ δ := ZFSet.mem_inter.mpr ⟨hbK, (mem_conds hq).2.1⟩
  have hβ₁ := union_mem_of_isOrdinal hδo (union_mem_of_isOrdinal hδo hβ₀ hα₁) hα₂
  set β := ht q ∪ α₁ ∪ α₂ with hβ
  obtain ⟨hβK, hβ1⟩ := ZFSet.mem_inter.mp hβ₁
  have h1 : ht q ⊆ β := fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h)))
  have h2 : α₁ ⊆ β := fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h)))
  have h3 : α₂ ⊆ β := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  obtain ⟨hr, hrq⟩ := S.raise hq hβ1 h1
  have hrK : cond V R k B (sup q) β (pro q) ∈ K₁ := hK.pair (hK.pair hsK (hK.pair hβK hfK)) hpa
  have hal {O' α} (hO' : O' ∈ reals V) (hs : O₂ ⊆ O') (hα : α ∈ δ) (hαβ : α ⊆ β) :
      AlmostSubset (O₂ ∩ apply B β) (O' ∩ apply B α) := by
    have hB := S.seq_le hβ1 hαβ (ZFSet.mem_inter.mp hα).2
    have hi : O₂ ∩ apply B β ⊆ ZFSet.omega := sub_omega (inter_reals hO₂ (S.seq_reals hβ1))
    exact AlmostSubset.inter (.of_subset fun _ h ↦ hs (ZFSet.mem_inter.mp h).1)
      ((AlmostSubset.of_subset fun _ h ↦ (ZFSet.mem_inter.mp h).2).trans hB hi) hi
  have hi : O₂ ∩ apply B β ⊆ ZFSet.omega := sub_omega (inter_reals hO₂ (S.seq_reals hβ1))
  refine ⟨_, mem_stages.mpr ⟨hr, hO₂, hrK, hO₂g⟩, ?_, fun h ↦ ?_, fun u' hu'' f' hf' he hpu' ↦ ?_⟩
  · simp only [fst_pair, snd_pair, sup_mk]
    exact ⟨S.condLe_trans hp hq hrq hqp, fun _ h ↦ hO₁O (hO₂O h), hqO⟩
  · rw [fst_pair]
    exact ⟨q, hqd h, hqK, hrq⟩
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    simp only [Kept, fst_pair, snd_pair, sup_mk, ht_mk]
    exact ⟨hof₁.mono fun _ W _ hW h ↦ ⟨hW, h.1, (hal hO₁ hO₂O hα₁ h2).trans h.2 hi⟩,
      hof₂.mono fun _ W _ hW h ↦ ⟨hW, h.1, (hal hO₂ (fun _ h ↦ h) hα₂ h3).trans h.2 hi⟩⟩

/-- **Total properness together with the isomorphism condition.** Below each condition `p` of `K₁`
there is a condition which is below a member of each dense set of `K₁` and below its image. -/
theorem exists_master (hCH : CHIn V) (hC : Close V R k B) (hF : NoFree V R)
    (hW : Supplied V R B) (H : IsoPair V θ K₁ K₂ h) (hP : conds V R k B ∈ K₁)
    (hh : apply h (conds V R k B) = conds V R k B) (hL : S.poset.le ∈ K₁)
    (hhL : apply h S.poset.le = S.poset.le) (hp : p ∈ conds V R k B) (hpK : p ∈ K₁) :
    ∃ q, S.poset.Le q p ∧ ∀ D ∈ K₁, D ⊆ conds V R k B → S.poset.IsDense D →
      ∃ r ∈ D, r ∈ K₁ ∧ S.poset.Le q r ∧ S.poset.Le q (apply h r) := by
  have hK := H.model₁
  have hKV := H.left.1
  have hKV' := H.right.1
  have hP' := reals_mem (V := V)
  have h1 := aleph1In_mem (M := V)
  have h0 : ∅ ∈ Model.height V K₁ := ZFSet.mem_inter.mpr
    ⟨elemSubmodel_empty_mem hK.mem hK.regular hK.omega hK.elem.2.2 ⟨p, hpK⟩, zero_mem⟩
  have hδ1 := hK.height_mem
  set δ := Model.height V K₁ with hδ
  have hδV := trans h1 hδ1
  obtain ⟨W₀, hW₀, hW₀g, b₀, hb₀, hWb₀, γ₀, hγ₀, hγb₀⟩ := hW δ hδ1
  obtain ⟨F, hFV, -, s, v, hran, hsA, hs0, hsR, hv⟩ := exists_run (S.stages_mem hKV hδV)
    (mem_stages.mpr ⟨hp, hW₀, hpK, hW₀g⟩) hKV H.left.2.1 hpK (S.definable_step hKV H.map_mem)
    fun z hz x hx ↦ S.exists_step hCH hC hF H hP hh hL hhL h0 hz hx
  -- the components of the run
  have hc (n) : ∃ p O, s n = ZFSet.pair p O ∧ p ∈ conds V R k B ∧ O ∈ reals V ∧ p ∈ K₁ := by
    obtain ⟨p, hp, O, hO, he, hpK, -⟩ := ZFSet.mem_pairSep.mp (hsA n)
    exact ⟨p, O, he, hp, hO, hpK⟩
  choose P O hs hPc hOr hPK using hc
  have hstep (n) := hsR n
  simp only [Step, hs, fst_pair, snd_pair] at hstep
  obtain ⟨hP0, hO0⟩ := ZFSet.pair_inj.mp ((hs 0).symm.trans hs0)
  have hle {m n : ℕ} (hmn : m ≤ n) : CondLe k B (P n) (P m) := by
    induction n, hmn using Nat.le_induction with
    | base => exact .refl
    | succ n _ ih => exact S.condLe_trans (hPc m) (hPc n) (hstep n).1.1 ih
  have hOs {m n : ℕ} (hmn : m ≤ n) : O n ⊆ O m := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ ih ((hstep n).1.2.1 h)
  have hnew {m n : ℕ} (hmn : m ≤ n) : ∀ η ∈ sup (P n), η ∉ sup (P m) → In k η (O m) := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h h' ↦ (h' h).elim
    | succ n hmn ih =>
      intro η hη hm
      by_cases hn : η ∈ sup (P n)
      · exact ih η hn hm
      · exact S.up ((hstep n).1.2.2 η hη hn) (hOr m) (.of_subset (hOs hmn))
  have hcm (n) := mem_conds (hPc n)
  have hcs (n) := (mem_ctbl h1).mp (hcm n).1
  have hcp (n) := (mem_ctbl S.proms_mem).mp (hcm n).2.2.1
  have hmod (n) := (pars_mem_model hK (hPc n) (hPK n)).2
  have hproK (n) : pro (P n) ⊆ K₁ := hK.countable_subset (hmod n).2.2.2 (hcp n).2.2
  have hhtδ (n) : ht (P n) ⊆ δ := (isOrdinal_aleph1In.mem hδ1).isTransitive _
    (ZFSet.mem_inter.mpr ⟨(hmod n).2.2.1, (hcm n).2.1⟩)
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
      In k ξ (O n) ∧ In k ξ (apply B (ht (P n))) := by
    obtain ⟨m, hm⟩ := hs'.mp hξ
    have hm' := (hle (le_max_left m n)).1 hm
    exact ⟨hnew (le_max_right m n) ξ hm' hn, (hle (le_max_right m n)).2.2.1 ξ hm' hn⟩
  -- the promises of the lower bound
  have hUV : K₁ ∪ K₂ ∈ V := union_mem hKV hKV'
  let A := ZFSet.prod K₁ (K₁ ∪ K₂)
  have hAV : A ∈ V := prod_mem hKV hUV
  have hAc : IsCountableIn V A := isCountableIn_prod hKV hUV H.left.2.1
    (isCountableIn_union hKV hKV' H.left.2.1 H.right.2.1)
  let Φ := ZFSet.sep (fun g ↦ ∃ t ∈ A, g = restr k (snd t) s' (sup (fst t))) (proms V R k B)
  have hres : Definable2 V fun t g : ZFSet.{u} ↦ g = restr k (snd t) s' (sup (fst t)) :=
    definable_restr S.filt_mem (.var 1) (.app1 definable_snd (fun _ ↦ snd_mem) (.var 0))
      (.const hs'V) (defTerm_sup (.app1 definable_fst (fun _ ↦ fst_mem) (.var 0)))
  have hΦV : Φ ∈ V := sep_mem_of_definable (by zfdef [hres]) S.proms_mem
  have hΦc : IsCountableIn V Φ := by
    obtain ⟨Z, hZ, hZc, hZm⟩ := NoNewReals.exists_countable_image hres hAV hAc fun t ht ↦
      ⟨_, ⟨restr_mem S.filt_mem (snd_mem (trans hAV ht)) hs'V (sup_mem (fst_mem (trans hAV ht))),
        rfl⟩, fun y hy ↦ hy.2⟩
    exact isCountableIn_of_subset hΦV hZ (fun g hg ↦ (hZm g).mpr ⟨trans hΦV hg,
      (ZFSet.mem_sep.mp hg).2⟩) hZc
  have hkey (n) {f f'} (hf : f ∈ pro (P n)) (hf' : f' = f ∨ f' = apply h f)
      (hfp : f' ∈ proms V R k B) : restr k f' s' (sup (P n)) ∈ Φ := by
    have hfK := hproK n hf
    have hf'K : f' ∈ K₁ ∪ K₂ := by
      rcases hf' with rfl | rfl
      exacts [ZFSet.mem_union.mpr (.inl hfK), ZFSet.mem_union.mpr (.inr (H.image hfK))]
    obtain ⟨h2, h3, h4⟩ := mem_proms.mp hfp
    refine ZFSet.mem_sep.mpr ⟨mem_proms.mpr ⟨restr_mem S.filt_mem h2 hs'V (hcs n).1,
      fun _ h ↦ h3 (restr_subset h), h4.mono restr_subset ?_⟩, ZFSet.pair (P n) f',
        ZFSet.pair_mem_prod.mpr ⟨hPK n, hf'K⟩, by rw [snd_pair, fst_pair]⟩
    obtain ⟨m, hnm, hvm⟩ := hv _ (hK.pair (hPK n) hfK) n
    have hk := (hstep m).2.2 (P n) (hPc n) f hf hvm (hle hnm.le)
    have hk' : Kept V k B f' (P (m + 1)) (P n) (O (m + 1)) := by
      rcases hf' with rfl | rfl
      exacts [hk.1, hk.2]
    refine Often.mono hk' fun α W hW hαW ⟨h5, h6⟩ ↦ ⟨pair_mem_restr.mpr ⟨hαW, fun ξ hξ hn ↦ ?_⟩,
      trivial⟩
    by_cases hξm : ξ ∈ sup (P (m + 1))
    · exact h5 ξ hξm hn
    · obtain ⟨h7, h8⟩ := hs'n (m + 1) hξ hξm
      exact S.up (S.inter h7 h8) hW h6
  -- the lower bound
  obtain ⟨β, hβ, hδβ, hγβ⟩ := exists_max hδ1 hγ₀
  have hq : cond V R k B s' β Φ ∈ conds V R k B := by
    obtain ⟨-, h2, -, W, hW, b, hb, hWb, hWs, hBb⟩ := hcm 0
    have hi := inter_reals hb hb₀
    have hBβ := S.seq_reals hβ
    refine mk_mem.mpr ⟨(mem_ctbl h1).mpr ⟨hs'V, ZFSet.sep_subset, hs'c⟩, hβ,
      (mem_ctbl S.proms_mem).mpr ⟨hΦV, ZFSet.sep_subset, hΦc⟩, W ∪ W₀, union_reals hW hW₀, b ∩ b₀,
      hi, S.union hW hW₀ hi (S.mono_right hW hi hb (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hWb)
        (S.mono_right hW₀ hi hb₀ (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hWb₀), fun ξ hξ ↦ ?_, ?_⟩
    · by_cases h : ξ ∈ sup (P 0)
      · exact S.up (hWs ξ h) (union_reals hW hW₀)
          (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
      · exact S.up (hO0 ▸ (hs'n 0 hξ h).1) (union_reals hW hW₀)
          (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
    · exact ((S.seq_le hβ (fun _ h ↦ hδβ (hhtδ 0 h)) h2).trans hBb (sub_omega hBβ)).inter
        ((S.seq_le hβ hγβ hγ₀).trans hγb₀ (sub_omega hBβ)) (sub_omega hBβ)
  have hqP (n) : CondLe k B (cond V R k B s' β Φ) (P n) ∧
      CondLe k B (cond V R k B s' β Φ) (apply h (P n)) := by
    have hsub : sup (P n) ⊆ s' := fun ξ hξ ↦ hs'.mpr ⟨n, hξ⟩
    have hht : ht (P n) ⊆ β := fun _ h ↦ hδβ (hhtδ n h)
    obtain ⟨h2, h3, h4, h5⟩ := map_cond H hP hh (hPc n) (hPK n)
    refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩ <;> simp only [sup_mk, ht_mk, pro_mk, h3, h4]
    · exact hsub
    · exact hht
    · exact fun ξ hξ hn ↦ (hs'n n hξ hn).2
    · exact fun f hf ↦ hkey n hf (.inl rfl) ((hcp n).2.1 hf)
    · exact hsub
    · exact hht
    · exact fun ξ hξ hn ↦ (hs'n n hξ hn).2
    · intro f hf
      have hfp := ((mem_ctbl S.proms_mem).mp (mem_conds h2).2.2.1).2.1 hf
      rw [h5, H.mem_image (hmod n).2.2.2 (hcp n).2.2] at hf
      obtain ⟨g, hg, rfl⟩ := hf
      exact hkey n hg (.inr rfl) hfp
  refine ⟨_, S.le_iff.mpr ⟨hq, hp, hP0 ▸ (hqP 0).1⟩, fun D hD hDs hd ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hv D hD 0
  obtain ⟨r, hr, hrK, hle'⟩ := (hstep n).2.1 (hn ▸ ⟨hDs, fun a ha ↦ by
    obtain ⟨b, hb, h⟩ := hd a ha
    exact ⟨b, hb, (S.le_iff.mp h).2.2⟩⟩)
  rw [hn] at hr
  have hrc := hDs hr
  have hm := map_cond H hP hh hrc hrK
  exact ⟨r, hr, hrK, S.le_iff.mpr ⟨hq, hrc, S.condLe_trans hrc (hPc _) (hqP (n + 1)).1 hle'⟩,
    S.le_iff.mpr ⟨hq, hm.1, S.condLe_trans hm.1 (map_cond H hP hh (hPc _) (hPK _)).1
      (hqP (n + 1)).2 (S.map_le H hL hhL hrc hrK (hPc _) (hPK _) hle')⟩⟩

/-- **The poset is totally proper.** -/
theorem totallyProper (hCH : CHIn V) (hC : Close V R k B) (hF : NoFree V R)
    (hW : Supplied V R B) : RowHitting.TotallyProper V S.poset := by
  intro θ hθ hr hl _ N hN hP hL p hp hpN
  obtain ⟨i, I, hI⟩ := IsoPair.refl hθ hr hl hN
  obtain ⟨q, hq, h⟩ := S.exists_master hCH hC hF hW I hP (hI _ hP) hL (hI _ hL) hp hpN
  exact ⟨q, hq, fun D hD hDs hd ↦
    let ⟨r, h1, h2, h3, _⟩ := h D hD hDs hd
    ⟨r, h1, h2, h3⟩⟩

/-- **The poset satisfies the isomorphism condition.** -/
theorem isPicIn (hCH : CHIn V) (hC : Close V R k B) (hF : NoFree V R) (hW : Supplied V R B) :
    IsPicIn V S.poset := by
  intro θ K₁ K₂ h H _ hP hL hhP hhL p hp hpK
  obtain ⟨q, hq, hD⟩ := S.exists_master hCH hC hF hW H hP hhP hL hhL hp hpK
  let F : Set ZFSet.{u} := {r | S.poset.Le q r ∧ S.poset.Le q (apply h r)}
  have hF (D) (hDK : D ∈ K₁) (hs : D ⊆ S.poset.P) (hd : S.poset.IsDense D) :
      ∃ p ∈ F, p ∈ D ∧ p ∈ K₁ :=
    let ⟨r, h1, h2, h3, h4⟩ := hD D hDK hs hd
    ⟨r, ⟨h3, h4⟩, h1, h2⟩
  exact ⟨q, hq, generic_of_filter hq.mem_left hF fun _ h ↦ h.1,
    moves_of_filter H hP hL hhL hF (fun _ h ↦ h.1) fun _ h ↦ h.2⟩

end Setting

end TopologyByExample.Forcing.FarRelationRows

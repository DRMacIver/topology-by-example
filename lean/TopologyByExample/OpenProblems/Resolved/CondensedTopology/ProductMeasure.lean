/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Supercompact
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Order types on small sets of ordinals and a normal ultrafilter

Let `U` be a normal fine `κ`-complete ultrafilter on `P_κ(Λ)`. For almost all `x` the
functions `α ↦ otp (x ∩ α)` have the following properties. Each function `h` with
`h x < otp (x ∩ α)` almost everywhere agrees almost everywhere with `x ↦ otp (x ∩ β)` for some
`β < α`. If `λ` is regular, then so is `otp (x ∩ λ)`. The set `x ∩ κ` is an ordinal,
and `x ∩ a` is the image of `x ∩ κ` under any given map of `κ` onto `a`.

These facts are combinatorial forms of statements on the ultrapower and are proved directly
from normality.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel

/-- A strongly inaccessible cardinal with a normal fine ultrafilter on `P_κ(Λ)`. -/
structure Base (V : Set ZFSet.{u}) [TransitiveModel V] (κ Λ U : ZFSet.{u}) : Prop where
  /-- The cardinal belongs to the model. -/
  kmem : κ ∈ V
  /-- It is uncountable. -/
  omega : ZFSet.omega ∈ κ
  /-- It is regular. -/
  reg : IsRegularCardinalIn V κ
  /-- It is a strong limit. -/
  power : ∀ μ ∈ κ, ∃ γ ∈ κ, HasInjectionIn V (powersetIn V μ) γ
  /-- The index set of the small sets belongs to the model. -/
  lmem : Λ ∈ V
  /-- The index set is an ordinal. -/
  ord : Λ.IsOrdinal
  /-- It contains `κ`. -/
  sub : κ ⊆ Λ
  /-- The ultrafilter. -/
  normal : IsNormalFineKappaCompleteUltrafilterIn V κ Λ U

/-- A property holds at almost all small sets. -/
def Ae (U : ZFSet.{u}) (φ : ZFSet.{u} → Prop) : Prop := ∃ A ∈ U, ∀ x ∈ A, φ x

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ Λ U : ZFSet.{u}}
  {φ ψ : ZFSet.{u} → Prop}

/-- Supercompactness supplies such an ultrafilter at every ordinal. -/
theorem Base.of_supercompact (h : IsSupercompactIn V κ) (hl : Λ ∈ V) (ho : Λ.IsOrdinal)
    (hs : κ ⊆ Λ) : ∃ U, Base V κ Λ U := by
  obtain ⟨U, -, hu⟩ := h.2.2.2 Λ hl ho hs
  exact ⟨U, h.1, h.2.1, h.2.2.1, (isStronglyInaccessibleIn_of_isSupercompactIn h).2.1,
    hl, ho, hs, hu⟩

namespace Base

variable (B : Base V κ Λ U)
include B

/-- The set of all small sets is in the model. -/
theorem imem : pKappaLambdaIn V κ Λ ∈ V := pKappaLambdaIn_mem B.kmem B.lmem

/-- The ultrafilter is in the model. -/
theorem umem : U ∈ V := B.normal.mem

/-- Sets of measure one consist of small sets. -/
theorem sub_idx {A : ZFSet.{u}} (h : A ∈ U) : A ⊆ pKappaLambdaIn V κ Λ :=
  (B.normal.mem_subset_pKappaLambda B.kmem B.lmem h).2

/-- A definable property holds almost everywhere when its extension has measure one. -/
theorem ae_iff (hd : Definable1 V φ) :
    Ae U φ ↔ ZFSet.sep φ (pKappaLambdaIn V κ Λ) ∈ U := by
  refine ⟨fun ⟨A, hA, h⟩ ↦ ?_, fun h ↦ ⟨_, h, fun x hx ↦ (ZFSet.mem_sep.1 hx).2⟩⟩
  exact B.normal.mem_of_superset B.kmem B.lmem hA (sep_mem_of_definable hd B.imem)
    ZFSet.sep_subset fun x hx ↦ ZFSet.mem_sep.2 ⟨B.sub_idx hA hx, h x hx⟩

/-- Monotonicity, using that the points are small sets. -/
theorem mono (h : Ae U φ) (hi : ∀ x ∈ pKappaLambdaIn V κ Λ, φ x → ψ x) : Ae U ψ := by
  obtain ⟨A, hA, h⟩ := h
  exact ⟨A, hA, fun x hx ↦ hi x (B.sub_idx hA hx) (h x hx)⟩

/-- Two properties holding almost everywhere hold together almost everywhere. -/
theorem and (h : Ae U φ) (h' : Ae U ψ) : Ae U fun x ↦ φ x ∧ ψ x := by
  obtain ⟨A, hA, h⟩ := h
  obtain ⟨C, hC, h'⟩ := h'
  exact ⟨_, B.normal.inter_mem A hA C hC, fun x hx ↦
    ⟨h x (ZFSet.mem_inter.1 hx).1, h' x (ZFSet.mem_inter.1 hx).2⟩⟩

/-- What holds everywhere holds almost everywhere. -/
theorem all (h : ∀ x ∈ pKappaLambdaIn V κ Λ, φ x) : Ae U φ := ⟨_, B.normal.top_mem, h⟩

/-- A property holding almost everywhere holds somewhere. -/
theorem exists_of_ae (h : Ae U φ) : ∃ x ∈ pKappaLambdaIn V κ Λ, φ x := by
  obtain ⟨A, hA, h⟩ := h
  obtain ⟨x, hx⟩ := B.normal.nonempty_of_mem hA
  exact ⟨x, B.sub_idx hA hx, h x hx⟩

/-- The ultrafilter decides each definable property. -/
theorem em (hd : Definable1 V φ) : Ae U φ ∨ Ae U fun x ↦ ¬ φ x := by
  have hs := sep_mem_of_definable hd B.imem
  rcases B.normal.ultra _ ((mem_powersetIn B.imem).2 ⟨hs, ZFSet.sep_subset⟩) with h | h
  · exact .inl ⟨_, h, fun x hx ↦ (ZFSet.mem_sep.1 hx).2⟩
  · refine .inr ⟨_, h, fun x hx hp ↦ ?_⟩
    obtain ⟨hx, hn⟩ := ZFSet.mem_sdiff.1 hx
    exact hn (ZFSet.mem_sep.2 ⟨hx, hp⟩)

/-- Fineness. -/
theorem ae_mem {α : ZFSet.{u}} (h : α ∈ Λ) : Ae U fun x ↦ α ∈ x :=
  ⟨_, B.normal.fine α h, fun _ hx ↦ (ZFSet.mem_sep.1 hx).2⟩

/-- Completeness for families indexed by a small set. -/
theorem ball {S : ZFSet.{u}} (hS : S ∈ V) (hs : ∃ γ ∈ κ, HasInjectionIn V S γ)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V R) (h : ∀ s ∈ S, Ae U (R s)) :
    Ae U fun x ↦ ∀ s ∈ S, R s x := by
  obtain ⟨γ, hγ, e, he, hei⟩ := hs
  have hU := B.umem
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (trans B.kmem hγ) hU
    (P := fun ξ A ↦ ∀ x ∈ A, ∀ s ∈ S, ZFSet.pair s ξ ∈ e → R s x) (by zfdef [hd]) fun ξ hξ ↦ by
      by_cases hs : ∃ s ∈ S, ZFSet.pair s ξ ∈ e
      · obtain ⟨s, hs, hse⟩ := hs
        obtain ⟨A, hA, hh⟩ := h s hs
        refine ⟨A, hA, fun x hx t ht hte ↦ ?_⟩
        rw [hei.2 t ht s hs ξ hξ hte hse]
        exact hh x hx
      · exact ⟨_, B.normal.top_mem, fun x _ s hs' he ↦ (hs ⟨s, hs', he⟩).elim⟩
  refine ⟨_, B.normal.kappa_complete γ hγ g hg hgf, fun x hx s hs ↦ ?_⟩
  obtain ⟨-, hx⟩ := ZFSet.mem_sep.1 hx
  have hm := pair_apply_mem (isFunction_of_isFunc hei.1) ((dom_eq_of_isFunc hei.1).symm ▸ hs)
  have hξ := apply_mem_codomain hei.1 hs
  exact hgs _ hξ x (hx _ hξ) s hs hm

/-- Completeness for families indexed by a member of `κ`. -/
theorem ball_mem {S : ZFSet.{u}} (hS : S ∈ κ) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 V R) (h : ∀ s ∈ S, Ae U (R s)) : Ae U fun x ↦ ∀ s ∈ S, R s x :=
  B.ball (trans B.kmem hS) ⟨S, hS, hasInjectionIn_refl (trans B.kmem hS)⟩ hd h

/-- Normality in the form of diagonal intersections. -/
theorem diag {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V R)
    (h : ∀ α ∈ Λ, Ae U (R α)) : Ae U fun x ↦ ∀ α ∈ x, R α x := by
  have hp : Definable1 V fun x ↦ ∀ α ∈ x, R α x := by zfdef [hd]
  refine (B.em hp).resolve_right fun hn ↦ ?_
  obtain ⟨A, hA, hn⟩ := hn
  have hAV := trans B.umem hA
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hAV B.lmem
    (P := fun x α ↦ α ∈ x ∧ ¬ R α x) (by zfdef [hd]) fun x hx ↦ by
      have hx' := hn x hx
      push Not at hx'
      obtain ⟨α, hα, hr⟩ := hx'
      exact ⟨α, ((mem_pKappaLambdaIn B.lmem).1 (B.sub_idx hA hx)).2.1 hα, hα, hr⟩
  obtain ⟨α, hα, hc⟩ := B.normal.normal A hA g hg hgf fun x hx ↦ (hgs x hx).1
  obtain ⟨x, -, hx⟩ := B.exists_of_ae (B.and (h α hα) ⟨_, hc, fun x hx ↦ hx⟩)
  obtain ⟨hxA, he⟩ := ZFSet.mem_sep.1 hx.2
  exact (he ▸ (hgs x hxA).2) hx.1

/-- Normality for regressive choices. -/
theorem regress {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V R)
    (h : Ae U fun x ↦ ∃ α ∈ x, R α x) : ∃ α ∈ Λ, Ae U (R α) := by
  by_contra! hn
  have hd' : Definable2 V fun α x ↦ ¬ R α x := by zfdef [hd]
  obtain ⟨x, -, ⟨α, hα, hr⟩, hx⟩ := B.exists_of_ae (B.and h (B.diag hd' fun α hα ↦
    (B.em (φ := R α) (by have hα' := trans B.lmem hα; zfdef [hd])).resolve_left (hn α hα)))
  exact hx α hα hr

end Base

/-- The set `T` gives the order types `otp (x ∩ α)`. -/
structure Types (V : Set ZFSet.{u}) [TransitiveModel V] (κ Λ T : ZFSet.{u}) : Prop where
  /-- The table belongs to the model. -/
  mem : T ∈ V
  /-- Its rows are functions into `κ`. -/
  func : ZFSet.IsFunc (pKappaLambdaIn V κ Λ) (funsIn V Λ κ) T
  /-- The recursion for order types. -/
  spec : ∀ x ∈ pKappaLambdaIn V κ Λ, ∀ α ∈ Λ, ∀ z,
    z ∈ apply (apply T x) α ↔ ∃ β ∈ x, β ∈ α ∧ z = apply (apply T x) β

/-- The order type of `x ∩ α` according to the table. -/
abbrev ot (T x α : ZFSet.{u}) : ZFSet.{u} := apply (apply T x) α

/-- An ordinal which injects into a member of a cardinal belongs to the cardinal. -/
theorem ordinal_mem_of_small {α γ : ZFSet.{u}} (hκ : IsCardinalIn V κ) (hκV : κ ∈ V)
    (ho : α.IsOrdinal) (hα : α ∈ V) (hγ : γ ∈ κ) (h : HasInjectionIn V α γ) : α ∈ κ := by
  refine (ho.mem_or_subset hκ.1).resolve_right fun hs ↦ ?_
  exact hκ.2 γ hγ (hasInjectionIn_trans hκV hα (trans hκV hγ) (hasInjectionIn_of_subset hκV hs) h)

/-- The table of order types exists. -/
theorem Base.exists_types (B : Base V κ Λ U) : ∃ T, Types V κ Λ T := by
  have hκ := B.kmem
  have hΛ := B.lmem
  have hcol {x α : ZFSet.{u}} (hx : x ∈ pKappaLambdaIn V κ Λ) (hα : α ∈ Λ) :
      ordCollapse x α ∈ κ := by
    obtain ⟨hxV, hxs, γ, hγ, hi⟩ := (mem_pKappaLambdaIn hΛ).1 hx
    have ho (y) (hy : y ∈ x) : y.IsOrdinal := B.ord.mem (hxs hy)
    obtain ⟨ht, f, hf, hb, -⟩ := ordCollapse_graph_mem hxV ho
    have hγV := trans hκ hγ
    have hom := isOrdinal_ordCollapse ho (B.ord.mem hα)
    have hm := ordCollapse_mem hxV (trans hΛ hα)
    refine ordinal_mem_of_small B.reg.1 hκ hom hm hγ
      (hasInjectionIn_trans hm ht hγV (hasInjectionIn_of_subset hm fun z hz ↦ ?_)
        (hasInjectionIn_trans ht hxV hγV ?_ hi))
    · obtain ⟨y, -, hy, rfl⟩ := mem_ordCollapse.1 hz
      exact mem_ordType.2 ⟨y, hy, rfl⟩
    · obtain ⟨g, hg, hg'⟩ := hasBijectionIn_symm hxV ht ⟨f, hf, hb⟩
      exact ⟨g, hg, hg'.1⟩
  obtain ⟨T, hT, hTf, hTs⟩ := exists_selector_of_definable B.imem (funsIn_mem hΛ hκ)
    (P := fun x f ↦ ∀ α ∈ Λ, ∀ z ∈ V,
      z ∈ apply f α ↔ ∃ β ∈ x, β ∈ α ∧ z = apply f β) (by zfdef) fun x hx ↦ by
      obtain ⟨hxV, hxs, -⟩ := (mem_pKappaLambdaIn hΛ).1 hx
      obtain ⟨f, hf, hfn, hfd, hfa⟩ := mkFuncIn_mem (M := V) hΛ
        (fun α hα ↦ ordCollapse_mem hxV (trans hΛ hα)) (definable2_ordCollapse hxV)
      refine ⟨f, (mem_funsIn hΛ hκ).2 ⟨hf, isFunc_of_apply_mem hfn hfd fun α hα ↦ ?_⟩,
        fun α hα z _ ↦ ?_⟩
      · rw [hfa α hα]
        exact hcol hx hα
      · rw [hfa α hα, mem_ordCollapse]
        constructor
        · rintro ⟨y, hy, hyx, rfl⟩
          exact ⟨y, hyx, hy, (hfa y (hxs hyx)).symm⟩
        · rintro ⟨y, hyx, hy, rfl⟩
          exact ⟨y, hy, hyx, (hfa y (hxs hyx)).symm⟩
  refine ⟨T, hT, hTf, fun x hx α hα z ↦ ?_⟩
  have hf := (mem_funsIn hΛ hκ).1 (apply_mem_codomain hTf hx)
  have hxs := ((mem_pKappaLambdaIn hΛ).1 hx).2.1
  constructor
  · intro hz
    exact (hTs x hx α hα z (trans (trans hκ (apply_mem_codomain hf.2 hα)) hz)).1 hz
  · rintro ⟨β, hβ, hβα, rfl⟩
    exact (hTs x hx α hα _ (trans hκ (apply_mem_codomain hf.2 (hxs hβ)))).2 ⟨β, hβ, hβα, rfl⟩

namespace Types

variable {T x α β : ZFSet.{u}} (H : Types V κ Λ T) (hx : x ∈ pKappaLambdaIn V κ Λ)
include H hx

/-- Order types are members of `κ`. -/
theorem ot_mem (hκ : κ ∈ V) (hΛ : Λ ∈ V) (hα : α ∈ Λ) : ot T x α ∈ κ :=
  apply_mem_codomain ((mem_funsIn hΛ hκ).1 (apply_mem_codomain H.func hx)).2 hα

/-- Order types increase along the set. -/
theorem ot_lt (hα : α ∈ Λ) (hβ : β ∈ x) (h : β ∈ α) : ot T x β ∈ ot T x α :=
  (H.spec x hx α hα _).2 ⟨β, hβ, h, rfl⟩

/-- Each smaller ordinal is the order type of an initial segment. -/
theorem ot_inv (hα : α ∈ Λ) {z : ZFSet.{u}} (hz : z ∈ ot T x α) :
    ∃ β ∈ x, β ∈ α ∧ z = ot T x β := (H.spec x hx α hα z).1 hz

/-- On an initial segment the order type is the identity. -/
theorem ot_self (hκ : κ ⊆ Λ) (hs : (x ∩ κ).IsTransitive) :
    ∀ α ∈ x ∩ κ, ot T x α = α := by
  intro α
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα
    have hα' := hκ (ZFSet.mem_inter.1 hα).2
    ext z
    refine ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨β, -, hβα, rfl⟩ := H.ot_inv hx hα' hz
      rwa [ih β hβα (hs _ hα hβα)]
    · rw [← ih z hz (hs _ hα hz)]
      exact H.ot_lt hx hα' (ZFSet.mem_inter.1 (hs _ hα hz)).1 hz

/-- The order type below `κ` is the initial segment itself. -/
theorem ot_kappa (ho : Λ.IsOrdinal) (hk : κ ∈ Λ) (hs : (x ∩ κ).IsTransitive) :
    ot T x κ = x ∩ κ := by
  have hκ : κ ⊆ Λ := ho.isTransitive _ hk
  ext z
  refine ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨β, hβ, hβκ, rfl⟩ := H.ot_inv hx hk hz
    have h := ZFSet.mem_inter.2 ⟨hβ, hβκ⟩
    rwa [H.ot_self hx hκ hs β h]
  · rw [← H.ot_self hx hκ hs z hz]
    exact H.ot_lt hx hk (ZFSet.mem_inter.1 hz).1 (ZFSet.mem_inter.1 hz).2

end Types

namespace Base

variable (B : Base V κ Λ U)
include B

/-- The trace on `κ` is a member of `κ`. -/
theorem ae_initial : Ae U fun x ↦ x ∩ κ ∈ κ := by
  have hκ := B.kmem
  have hk := B.reg.1.1
  have h1 : Ae U fun x ↦ ∀ α ∈ x, α ∈ κ → ∀ β ∈ α, β ∈ x :=
    B.diag (by zfdef) fun α hα ↦ by
      by_cases h : α ∈ κ
      · exact B.mono (B.ball_mem h (R := fun β x ↦ β ∈ x) (by zfdef) fun β hβ ↦
          B.ae_mem (B.ord.isTransitive _ hα hβ)) fun x _ hx _ ↦ hx
      · exact B.all fun x _ h' ↦ (h h').elim
  refine B.mono h1 fun x hx h ↦ ?_
  obtain ⟨hxV, hxs, γ, hγ, hi⟩ := (mem_pKappaLambdaIn B.lmem).1 hx
  have ho : (x ∩ κ).IsOrdinal := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun α hα β hβ ↦ ?_, fun α hα ↦ hk.mem (ZFSet.mem_inter.1 hα).2⟩
    obtain ⟨hα, hακ⟩ := ZFSet.mem_inter.1 hα
    exact ZFSet.mem_inter.2 ⟨h α hα hακ β hβ, hk.isTransitive _ hακ hβ⟩
  have hm := inter_mem hxV hκ
  exact ordinal_mem_of_small B.reg.1 hκ ho hm hγ (hasInjectionIn_trans hm hxV (trans hκ hγ)
    (hasInjectionIn_of_subset hm fun _ h ↦ (ZFSet.mem_inter.1 h).1) hi)

/-- Small sets of size `κ` are traced by any enumeration. -/
theorem ae_enum {a e : ZFSet.{u}} (ha : a ∈ V) (has : a ⊆ Λ) (he : e ∈ V)
    (hef : ZFSet.IsFunc κ a e) (hes : ∀ α ∈ a, ∃ ξ ∈ κ, α = apply e ξ) :
    Ae U fun x ↦ ∀ α ∈ a, α ∈ x ↔ ∃ ξ ∈ κ, ξ ∈ x ∧ α = apply e ξ := by
  have hκ := B.kmem
  have h1 : Ae U fun x ↦ ∀ ξ ∈ x, ξ ∈ κ → apply e ξ ∈ x := B.diag (by zfdef) fun ξ hξ ↦ by
    by_cases h : ξ ∈ κ
    · exact B.mono (B.ae_mem (has (apply_mem_codomain hef h))) fun x _ hx _ ↦ hx
    · exact B.all fun x _ h' ↦ (h h').elim
  have h2 : Ae U fun x ↦ ∀ α ∈ x, α ∈ a → ∃ ξ ∈ κ, ξ ∈ x ∧ α = apply e ξ :=
    B.diag (by zfdef) fun α hα ↦ by
      by_cases h : α ∈ a
      · obtain ⟨ξ, hξ, he⟩ := hes α h
        exact B.mono (B.ae_mem (B.sub hξ)) fun x _ hx _ ↦ ⟨ξ, hξ, hx, he⟩
      · exact B.all fun x _ h' ↦ (h h').elim
  refine B.mono (B.and h1 h2) fun x _ h α hα ↦ ⟨fun hx ↦ h.2 α hx hα, ?_⟩
  rintro ⟨ξ, hξ, hx, rfl⟩
  exact h.1 ξ hx hξ

/-- Closure of the initial segment under a definable total relation on `κ`. -/
theorem ae_closed {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V R)
    (h : ∀ ξ ∈ κ, ∃ η ∈ κ, R ξ η) :
    Ae U fun x ↦ ∀ ξ ∈ x, ξ ∈ κ → ∃ η ∈ x, η ∈ κ ∧ R ξ η := by
  have hκ := B.kmem
  refine B.diag (by zfdef [hd]) fun ξ _ ↦ ?_
  by_cases hξ : ξ ∈ κ
  · obtain ⟨η, hη, hr⟩ := h ξ hξ
    exact B.mono (B.ae_mem (B.sub hη)) fun x _ hx _ ↦ ⟨η, hx, hη, hr⟩
  · exact B.all fun x _ h' ↦ (hξ h').elim

/-- A regressive value is an order type of a proper initial segment. -/
theorem ae_rep {T α : ZFSet.{u}} (H : Types V κ Λ T) (hα : α ∈ Λ)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V R)
    (h : Ae U fun x ↦ ∃ z ∈ ot T x α, R z x) :
    ∃ β ∈ α, Ae U fun x ↦ β ∈ x ∧ R (ot T x β) x := by
  have hT := H.mem
  have hαV := trans B.lmem hα
  obtain ⟨β, hβ, hr⟩ := B.regress (R := fun β x ↦ β ∈ α ∧ R (ot T x β) x) (by zfdef [hd])
    (B.mono h fun x hx ⟨z, hz, hr⟩ ↦ by
      obtain ⟨β, hβ, hβα, rfl⟩ := H.ot_inv hx hα hz
      exact ⟨β, hβ, hβα, hr⟩)
  obtain ⟨-, -, hb, -⟩ := B.exists_of_ae hr
  exact ⟨β, hb, B.mono (B.and (B.ae_mem hβ) hr) fun x _ h ↦ ⟨h.1, h.2.2⟩⟩

/-- Regularity passes to the order type of the trace. -/
theorem ae_regular {T l : ZFSet.{u}} (H : Types V κ Λ T) (hl : l ∈ Λ)
    (hr : IsRegularCardinalIn V l) (hk : κ ∈ l) :
    Ae U fun x ↦ IsRegularUncountableIn V (ot T x l) := by
  have hT := H.mem
  have hκ := B.kmem
  have hΛ := B.lmem
  have hlV := trans hΛ hl
  have hI := B.imem
  have hU := B.umem
  have hκΛ : κ ∈ Λ := B.ord.isTransitive _ hl hk
  have hbd : Ae U fun x ↦ ∀ α ∈ ot T x l, ∀ f ∈ V, ZFSet.IsFunc α (ot T x l) f →
      ∃ β ∈ ot T x l, ∀ ξ ∈ α, apply f ξ ∈ β := by
    refine (B.em (by zfdef)).resolve_right fun hn ↦ ?_
    have hn' : Ae U fun x ↦ ∃ z ∈ ot T x l, ∃ f ∈ V, ZFSet.IsFunc z (ot T x l) f ∧
        ∀ β ∈ ot T x l, ∃ ξ ∈ z, apply f ξ ∉ β := B.mono hn fun x _ h ↦ by
      push Not at h
      exact h
    obtain ⟨b, hb, A, hA, hs⟩ := B.ae_rep H hl
      (R := fun z x ↦ ∃ f ∈ V, ZFSet.IsFunc z (ot T x l) f ∧
        ∀ β ∈ ot T x l, ∃ ξ ∈ z, apply f ξ ∉ β) (by zfdef) hn'
    have hAV := trans hU hA
    have hbV := trans hlV hb
    have hPow := powersetIn_mem (prod_mem hκ hκ)
    have hbΛ : b ∈ Λ := B.ord.isTransitive _ hl hb
    obtain ⟨F, hF, -, hFs⟩ := exists_selector_of_definable hAV hPow
      (P := fun x f ↦ ZFSet.IsFunc (ot T x b) (ot T x l) f ∧
        ∀ β ∈ ot T x l, ∃ ξ ∈ ot T x b, apply f ξ ∉ β) (by zfdef) fun x hx ↦ by
        obtain ⟨-, f, hf, hff, h⟩ := hs x hx
        have hxI := B.sub_idx hA hx
        refine ⟨f, (mem_powersetIn (prod_mem hκ hκ)).2 ⟨hf, fun p hp ↦ ?_⟩, hff, h⟩
        obtain ⟨y, hy, z, hz, rfl⟩ := ZFSet.mem_prod.1 (hff.1 hp)
        exact ZFSet.pair_mem_prod.2
          ⟨B.reg.1.1.isTransitive _ (H.ot_mem hxI hκ hΛ hbΛ) hy,
            B.reg.1.1.isTransitive _ (H.ot_mem hxI hκ hΛ hl) hz⟩
    let R (ζ g : ZFSet.{u}) := ZFSet.sep (fun x ↦ x ∈ A ∧ (ζ ∈ x → g ∈ x ∧
      ot T x g = apply (apply F x) (ot T x ζ))) (pKappaLambdaIn V κ Λ) ∈ U
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hbV hlV (P := R)
      (by unfold R; zfdef) fun ζ hζ ↦ by
        have hζV := trans hbV hζ
        obtain ⟨γ, hγ, h⟩ := B.ae_rep H hl
          (R := fun z x ↦ z = apply (apply F x) (ot T x ζ)) (by zfdef)
          ⟨_, B.normal.inter_mem A hA _ (B.normal.fine ζ (B.ord.isTransitive _ hbΛ hζ)),
            fun x hx ↦ by
              obtain ⟨hxA, hx⟩ := ZFSet.mem_inter.1 hx
              obtain ⟨hxI, hζx⟩ := ZFSet.mem_sep.1 hx
              exact ⟨_, apply_mem_codomain (hFs x hxA).1 (H.ot_lt hxI hbΛ hζx hζ), rfl⟩⟩
        have hγV := trans hlV hγ
        refine ⟨γ, hγ, (B.ae_iff (by zfdef)).1 (B.mono (B.and ⟨A, hA, fun x hx ↦ hx⟩ h)
          fun x _ h ↦ ⟨h.1, fun _ ↦ h.2⟩)⟩
    obtain ⟨σ, hσ, hb'⟩ := hr.2.2 b hb g hg hgf
    have hσΛ : σ ∈ Λ := B.ord.isTransitive _ hl hσ
    have hd : Ae U fun x ↦ ∀ ζ ∈ x, ζ ∈ b → apply g ζ ∈ x ∧
        ot T x (apply g ζ) = apply (apply F x) (ot T x ζ) := B.diag (by zfdef) fun ζ _ ↦ by
      by_cases hζ : ζ ∈ b
      · obtain ⟨C, hC, h⟩ : Ae U _ := ⟨_, hgs ζ hζ, fun x hx ↦ (ZFSet.mem_sep.1 hx).2⟩
        exact B.mono (B.and (B.ae_mem (B.ord.isTransitive _ hbΛ hζ)) ⟨C, hC, h⟩)
          fun x _ h _ ↦ h.2.2 h.1
      · exact B.all fun x _ h ↦ (hζ h).elim
    obtain ⟨x, hx, ⟨hxA, hσx⟩, hd⟩ :=
      B.exists_of_ae (B.and (B.and ⟨A, hA, fun x hx ↦ hx⟩ (B.ae_mem hσΛ)) hd)
    obtain ⟨ξ, hξ, hn⟩ := (hFs x hxA).2 _ (H.ot_lt hx hl hσx hσ)
    obtain ⟨ζ, hζ, hζb, rfl⟩ := H.ot_inv hx hbΛ hξ
    obtain ⟨h1, h2⟩ := hd ζ hζ hζb
    exact hn (h2 ▸ H.ot_lt hx hσΛ h1 (hb' ζ hζb))
  refine B.mono (B.and (B.and hbd B.ae_initial)
    (B.and (B.ae_mem (B.sub B.omega)) (B.ae_mem hκΛ))) fun x hx h ↦ ?_
  obtain ⟨⟨hbd, hin⟩, hωx, hκx⟩ := h
  have hθ := H.ot_mem hx hκ hΛ hl
  have hθo := B.reg.1.1.mem hθ
  have hθV := trans hκ hθ
  have hω : ZFSet.omega ∈ ot T x l := by
    refine hθo.mem_trans ?_ (H.ot_lt hx hl hκx hk)
    rw [H.ot_kappa hx B.ord hκΛ (B.reg.1.1.mem hin).isTransitive]
    exact ZFSet.mem_inter.2 ⟨hωx, B.omega⟩
  refine ⟨⟨⟨hθo, fun α hα hi ↦ ?_⟩, hθo.isTransitive _ hω, hbd⟩, hω⟩
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hθV (trans hθV hα) hω hi
  obtain ⟨β, hβ, h⟩ := hbd α hα f hf hff
  obtain ⟨ξ, hξ, he⟩ := hfs β hβ
  have := h ξ hξ
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) he] at this
  exact ZFSet.mem_irrefl _ this

end Base

end TopologyByExample.Forcing.ProductModel

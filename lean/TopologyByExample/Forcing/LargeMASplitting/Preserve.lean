/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargeMAModel
public import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.LargeMAModel

/-!
# Cohen reals of the large-continuum iteration stay splitting

We work in the ground model of the finite-support iteration of length `ℵ_{ω+1}` of
`TopologyByExample.Forcing.Examples.LargeMAModel`. A name for a set of natural numbers is given by
a set `X` of pairs `(m, t)`, where the condition `t` puts `m` into the set. A condition is good for
the stage `ξ` if it forces that the set is infinite and avoids the set of the numbers which a fixed
relation `W` relates to the generic value at `ξ`.

The main result is `narrow`: for each `X` only `ℵ₁` of the stages in `S` have a good condition, if
arbitrary large numbers can be related to an extension of any value at the stages in `S`
(`Catching`), and if names can be made countable (`Thin`). The proof is by induction on the length
of the iteration. At a limit stage, either every such `ξ` is below a coordinate of one of the
countably many conditions in the name, or the name is bounded by an earlier stage, and then it is
independent of the value at any later `ξ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LargeMASplitting

open TransitiveModel

section Small

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A set of size at most `ℵ₁` in the model. -/
abbrev IsSmall (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : Prop :=
  HasInjectionIn V T (aleph1In V)

theorem IsSmall.subset {T U : ZFSet.{u}} (hT : T ∈ V) (hU : U ∈ V) (h : IsSmall V U)
    (hs : T ⊆ U) : IsSmall V T :=
  hasInjectionIn_trans hT hU aleph1In_mem (hasInjectionIn_of_subset hT hs) h

theorem isSmall_of_countable {T : ZFSet.{u}} (hT : T ∈ V) (h : IsCountableIn V T) :
    IsSmall V T :=
  hasInjectionIn_trans hT omega_mem aleph1In_mem h
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))

/-- A set covered by at most `ℵ₁` definable small pieces is small. -/
theorem isSmall_of_cover {T I : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop} (hT : T ∈ V)
    (hI : I ∈ V) (hi : IsSmall V I) (hR : Definable2 V R) (hc : ∀ x ∈ T, ∃ i ∈ I, R i x)
    (hs : ∀ i ∈ I, ∀ U ∈ V, U ⊆ T → (∀ x ∈ U, R i x) → IsSmall V U) : IsSmall V T := by
  have hsec (i : ZFSet.{u}) (hi : i ∈ V) : ZFSet.sep (fun x ↦ R i x) T ∈ V :=
    sep_mem_of_definable (by zfdef [hR]) hT
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
    (P := fun i A ↦ ∀ x ∈ T, x ∈ A ↔ R i x) hI (powersetIn_mem hT) (by zfdef [hR])
    (fun i hi ↦ ⟨ZFSet.sep (fun x ↦ R i x) T, (mem_powersetIn hT).mpr
      ⟨hsec i (trans hI hi), ZFSet.sep_subset⟩, fun x hx ↦
        ZFSet.mem_sep.trans (and_iff_right hx)⟩)
  have hFn := isFunction_of_isFunc hFf
  have hd := dom_eq_of_isFunc hFf
  refine IsSmall.subset hT (sUnion_mem (ran_mem hF)) (hasInjectionIn_sUnion_of_indexed_card
    aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hI hi hF hFn hd
    fun i hi ↦ ?_) fun x hx ↦ ?_
  · obtain ⟨hA, hAT⟩ := (mem_powersetIn hT).mp (apply_mem_codomain hFf hi)
    exact hs i hi _ hA hAT fun x hx ↦ (hFs i hi x (hAT hx)).mp hx
  · obtain ⟨i, hi, h⟩ := hc x hx
    exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨i, pair_apply_mem hFn (hd.symm ▸ hi)⟩,
      (hFs i hi x hx).mpr h⟩

/-- A set covered by two small sets is small. -/
theorem IsSmall.union {T U W : ZFSet.{u}} (hT : T ∈ V) (hU : U ∈ V) (hW : W ∈ V)
    (h : IsSmall V U) (h' : IsSmall V W) (hc : ∀ x ∈ T, x ∈ U ∨ x ∈ W) : IsSmall V T := by
  have hS : ({U, W} : ZFSet.{u}) ∈ V := insert_mem hU (singleton_mem hW)
  refine IsSmall.subset hT (sUnion_mem hS) (hasInjectionIn_sUnion_of_aleph1 hS
    (isSmall_of_countable hS (isCountableIn_upair hU hW)) fun A hA ↦ ?_) fun x hx ↦ ?_
  · rcases ZFSet.mem_pair.mp hA with rfl | rfl <;> assumption
  · exact ZFSet.mem_sUnion.mpr ((hc x hx).elim (fun h ↦ ⟨U, by simp, h⟩) fun h ↦ ⟨W, by simp, h⟩)

end Small

section Tail

variable {p q u β γ η : ZFSet.{u}}

/-- The part of a condition on coordinates outside `β`. -/
def tail (p β : ZFSet.{u}) : ZFSet.{u} := p \ restrict p β

theorem pair_mem_tail : ZFSet.pair γ η ∈ tail p β ↔ ZFSet.pair γ η ∈ p ∧ γ ∉ β := by
  rw [tail, ZFSet.mem_sdiff, pair_mem_restrict]
  tauto

theorem tail_union (hr : restrict (q ∪ tail p β) β = q) : tail (q ∪ tail p β) β = tail p β := by
  ext z
  rw [tail, hr, ZFSet.mem_sdiff, ZFSet.mem_union]
  refine ⟨fun h ↦ h.1.resolve_left h.2, fun h ↦ ⟨.inr h, fun hq ↦ ?_⟩⟩
  rw [← hr] at hq
  obtain ⟨-, γ, hγ, ξ, rfl⟩ := mem_restrict.mp hq
  exact (pair_mem_tail.mp h).2 hγ

/-- The tail expressed by a definable condition. -/
theorem tail_eq_iff : tail p β = u ↔
    (∀ z ∈ p, z ∈ restrict p β ∨ z ∈ u) ∧ ∀ z ∈ u, z ∈ p ∧ z ∉ restrict p β := by
  constructor
  · rintro rfl
    exact ⟨fun z hz ↦ (em _).imp_right fun h ↦ ZFSet.mem_sdiff.mpr ⟨hz, h⟩,
      fun z hz ↦ ZFSet.mem_sdiff.mp hz⟩
  · rintro ⟨h, h'⟩
    ext z
    rw [tail, ZFSet.mem_sdiff]
    exact ⟨fun hz ↦ (h z hz.1).resolve_left hz.2, h' z⟩

end Tail

section Order

variable {V : Set ZFSet.{u}} [TransitiveModel V] {book α β p q r s t : ZFSet.{u}}

omit [TransitiveModel V] in
theorem isOrdinal_insert_self (hα : ZFSet.IsOrdinal α) : ZFSet.IsOrdinal (insert α α) := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨fun u hu v hv ↦ ZFSet.mem_insert_iff.mpr (.inr ?_), fun u hu ↦ ?_⟩ <;>
    rcases ZFSet.mem_insert_iff.mp hu with rfl | hu
  exacts [hv, hα.isTransitive.mem_trans hv hu, hα, hα.mem hu]

/-- The stages of the iteration, including the last one. -/
abbrev IsStage (V : Set ZFSet.{u}) [TransitiveModel V] (α : ZFSet.{u}) : Prop :=
  α ∈ insert (lmaLambda V) (lmaLambda V)

theorem IsStage.mem (h : IsStage V α) : α ∈ V := by
  rcases ZFSet.mem_insert_iff.mp h with rfl | h
  exacts [lmaLambda_mem, trans lmaLambda_mem h]

theorem IsStage.sub (h : IsStage V α) : α ⊆ lmaLambda V := by
  rcases ZFSet.mem_insert_iff.mp h with rfl | h
  exacts [fun _ h ↦ h, isOrdinal_lmaLambda.isTransitive _ h]

theorem IsStage.ord (h : IsStage V α) : ZFSet.IsOrdinal α := by
  rcases ZFSet.mem_insert_iff.mp h with rfl | h
  exacts [isOrdinal_lmaLambda, isOrdinal_lmaLambda.mem h]

theorem IsStage.down (h : IsStage V α) (hβ : β ∈ α) : IsStage V β :=
  ZFSet.mem_insert_of_mem _ (h.sub hβ)

theorem IsStage.subset_of_mem (h : IsStage V α) (hβ : β ∈ α) : β ⊆ α := h.ord.isTransitive _ hβ

theorem IsStage.succ (h : IsStage V α) (hβ : β ∈ α) : IsStage V (insert β β) := by
  have hs : insert β β ⊆ α := fun γ hγ ↦ by
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
    exacts [hβ, h.subset_of_mem hβ hγ]
  have ho : ZFSet.IsOrdinal (insert β β) := isOrdinal_insert_self (h.ord.mem hβ)
  rcases ZFSet.IsOrdinal.mem_trichotomous ho h.ord with h' | h' | h'
  · exact h.down h'
  · exact h' ▸ h
  · exact (ZFSet.mem_irrefl α (hs h')).elim

/-- The order of a stage. -/
abbrev Le (V : Set ZFSet.{u}) [TransitiveModel V] (book α p q : ZFSet.{u}) : Prop :=
  ZFSet.pair p q ∈ lmaIterLe V book α

theorem Le.left (hα : IsStage V α) (h : Le V book α p q) : p ∈ fsDomain V α :=
  ((mem_lmaIterLe_iff hα.sub hα.mem).mp h).1

theorem Le.right (hα : IsStage V α) (h : Le V book α p q) : q ∈ fsDomain V α :=
  ((mem_lmaIterLe_iff hα.sub hα.mem).mp h).2.1

theorem le_refl (hα : IsStage V α) (h : p ∈ fsDomain V α) : Le V book α p p :=
  (lmaIterLe_preorder_and_restrict α hα).1 p h

theorem Le.trans (hα : IsStage V α) (h : Le V book α p q) (h' : Le V book α q r) :
    Le V book α p r :=
  (lmaIterLe_preorder_and_restrict α hα).2.1 p q r h h'

theorem restrict_dom (hα : IsStage V α) (hβ : IsStage V β) (hs : β ⊆ α) (h : p ∈ fsDomain V α) :
    restrict p β ∈ fsDomain V β :=
  restrict_mem_fsDomain hα.mem hβ.mem hs h

theorem restrict_self (hβ : IsStage V β) (h : p ∈ fsDomain V β) : restrict p β = p :=
  restrict_eq_self_of_mem_fsDomain hβ.mem h

theorem Le.lift (hα : IsStage V α) (hβ : IsStage V β) (hs : β ⊆ α) (h : Le V book β p q) :
    Le V book α p q :=
  (lmaIter_le_iff_of_mem hα hβ hs (h.left hβ) (h.right hβ)).mpr h

/-- Amalgamation of a condition with a stronger condition at an earlier stage. -/
theorem amalgamate (hα : IsStage V α) (hβ : IsStage V β) (hs : β ⊆ α) (hp : p ∈ fsDomain V α)
    (h : Le V book β q (restrict p β)) :
    q ∪ tail p β ∈ fsDomain V α ∧ restrict (q ∪ tail p β) β = q ∧
      Le V book α (q ∪ tail p β) q ∧ Le V book α (q ∪ tail p β) p :=
  lmaIter_compat_of_le_restrict hα hβ hs hp (h.left hβ) h

theorem le_restrict (hα : IsStage V α) (hβ : IsStage V β) (hs : β ⊆ α) (hp : p ∈ fsDomain V α) :
    Le V book α p (restrict p β) := by
  have h := amalgamate (book := book) hα hβ hs hp (le_refl hβ (restrict_dom hα hβ hs hp))
  have he : restrict p β ∪ tail p β = p := by
    ext z
    rw [tail, ZFSet.mem_union, ZFSet.mem_sdiff]
    exact ⟨fun h ↦ h.elim (fun h ↦ (mem_restrict.mp h).1) (·.1),
      fun h ↦ (em _).imp_right fun h' ↦ ⟨h, h'⟩⟩
  rw [he] at h
  exact h.2.2.1

theorem Le.restrict (hα : IsStage V α) (hβ : IsStage V β) (hs : β ⊆ α) (h : Le V book α p q) :
    Le V book β (restrict p β) (restrict q β) :=
  lmaIter_le_restrict hα hβ hs h

theorem apply_eq_of_tail_eq {γ : ZFSet.{u}} (hp : IsFunction p) (hs : IsFunction s)
    (h : tail p β = tail s β) (hγ : γ ∈ dom p) (hβ : γ ∉ β) :
    γ ∈ dom s ∧ apply p γ = apply s γ := by
  have h1 := pair_mem_tail.mpr ⟨pair_apply_mem hp hγ, hβ⟩
  rw [h] at h1
  have h2 := (pair_mem_tail.mp h1).1
  exact ⟨mem_dom.mpr ⟨_, h2⟩, (apply_eq_of_mem hs h2).symm⟩

/-- A condition is below `p` if its restriction to `β` is below that of `p`, and it is below a
condition with the same tail as `p`. -/
theorem le_of_tail_eq (hα : IsStage V α) (hβ : IsStage V β)
    (hp : p ∈ fsDomain V α) (h : Le V book α r s) (ht : tail p β = tail s β)
    (hr : Le V book β (restrict r β) (Forcing.restrict p β)) : Le V book α r p := by
  obtain ⟨hrα, hsα, hd, hc⟩ := (mem_lmaIterLe_iff hα.sub hα.mem).mp h
  obtain ⟨-, -, hd', hc'⟩ := (mem_lmaIterLe_iff hβ.sub hβ.mem).mp hr
  have hpf := ((mem_fsDomain hα.mem).mp hp).2.2.1
  have hsf := ((mem_fsDomain hα.mem).mp hsα).2.2.1
  have hrf := ((mem_fsDomain hα.mem).mp hrα).2.2.1
  refine (mem_lmaIterLe_iff hα.sub hα.mem).mpr ⟨hrα, hp, fun γ hγ ↦ ?_, fun γ hγ hG ↦ ?_⟩
  · by_cases hγβ : γ ∈ β
    · have := hd' (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩)
      rw [dom_restrict] at this
      exact (ZFSet.mem_inter.mp this).1
    · exact hd (apply_eq_of_tail_eq hpf hsf ht hγ hγβ).1
  · by_cases hγβ : γ ∈ β
    · have h1 : γ ∈ dom (Forcing.restrict p β) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩
      have h2 := hd' h1
      rw [dom_restrict] at h2
      have h3 := hc' γ h1 hG
      rwa [restrict_restrict_of_subset (hβ.subset_of_mem hγβ), apply_restrict hpf hγ hγβ,
        apply_restrict hrf (ZFSet.mem_inter.mp h2).1 hγβ] at h3
    · obtain ⟨h1, h2⟩ := apply_eq_of_tail_eq hpf hsf ht hγ hγβ
      rw [h2]
      exact hc γ h1 hG

end Order

section Good

variable {V : Set ZFSet.{u}} [TransitiveModel V] {book S W : ZFSet.{u}}

/-- The condition `p` forces that the set named by `X` is infinite. -/
def Inf (P le X p : ZFSet.{u}) : Prop :=
  ∀ q ∈ P, ZFSet.pair q p ∈ le → ∀ k ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, k ∈ m ∧
    ∃ r ∈ P, ZFSet.pair r q ∈ le ∧ ∃ t ∈ P, ZFSet.pair m t ∈ X ∧ ZFSet.pair r t ∈ le

/-- No condition below `p` puts a number into the set named by `X` while its value at `ξ` is
related to that number by `W`. -/
def Avoid (o P le X W p ξ : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ t ∈ P, ZFSet.pair m t ∈ X → ∀ r ∈ P, ZFSet.pair r p ∈ le →
    ZFSet.pair r t ∈ le → ∀ η ∈ o, ZFSet.pair m η ∈ W → ZFSet.pair ξ η ∉ r

/-- The condition `p` forces that the infinite set named by `X` avoids the set given by `W` and
the value at `ξ`. -/
def Good (o P le X W p ξ : ZFSet.{u}) : Prop := Inf P le X p ∧ Avoid o P le X W p ξ

theorem definable3_good {o P le : ZFSet.{u}} (ho : o ∈ V) (hP : P ∈ V) (hle : le ∈ V)
    (hW : W ∈ V) : Definable3 V fun X p ξ ↦ Good o P le X W p ξ := by
  unfold Good Inf Avoid
  zfdef

/-- At stage `α` only a small set of indices in `S` has good conditions for one name. -/
def Narrow (V : Set ZFSet.{u}) [TransitiveModel V] (book S W α : ZFSet.{u}) : Prop :=
  ∀ X ∈ V, ∀ T ∈ V, (∀ ξ ∈ T, ξ ∈ S ∧ ξ ∈ α ∧ ∃ p ∈ fsDomain V α,
    Good (aleph1In V) (fsDomain V α) (lmaIterLe V book α) X W p ξ) → IsSmall V T

variable {α β X T u p : ZFSet.{u}}

/-- Good conditions with a fixed tail outside `β` give good conditions at stage `β`. -/
theorem Narrow.of_tail (hB : book ∈ V)
    (hF : ZFSet.IsFunc (lmaLambda V) (lmaNicePreorders V) book) (hα : IsStage V α)
    (hβ : IsStage V β) (hs : β ⊆ α) (h : Narrow V book S W β) (hX : X ∈ V) (hu : u ∈ V)
    (hT : T ∈ V) (hc : ∀ ξ ∈ T, ξ ∈ S ∧ ξ ∈ β ∧ ∃ p ∈ fsDomain V α, tail p β = u ∧
      Good (aleph1In V) (fsDomain V α) (lmaIterLe V book α) X W p ξ) : IsSmall V T := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := fsDomain_mem (M := V) hα.mem
  have hQ := fsDomain_mem (M := V) hβ.mem
  have hle := lmaIterLe_mem hB hF hα
  have hβV := hβ.mem
  let Y := ZFSet.pairSep (fun m q ↦ ∃ r ∈ fsDomain V α, restrict r β = q ∧
    ∃ t ∈ fsDomain V α, ZFSet.pair m t ∈ X ∧ ZFSet.pair r t ∈ lmaIterLe V book α ∧
      ∃ s ∈ fsDomain V α, tail s β = u ∧ ZFSet.pair r s ∈ lmaIterLe V book α)
    ZFSet.omega.{u} (fsDomain V β)
  have hY : Y ∈ V := pairSep_mem (by simp only [tail_eq_iff]; zfdef) hw hQ
  refine h Y hY T hT fun ξ hξ ↦ ?_
  obtain ⟨hξS, hξβ, p, hp, hpu, hinf, hav⟩ := hc ξ hξ
  refine ⟨hξS, hξβ, restrict p β, restrict_dom hα hβ hs hp, fun q hq hqp k hk ↦ ?_,
    fun m hm q' hq' hmq q hq hqp hqq' η hη hmη hξq ↦ ?_⟩
  · obtain ⟨hsP, hsr, -, hsp⟩ := amalgamate hα hβ hs hp hqp
    obtain ⟨m, hm, hkm, r, hr, hrs, t, ht, hmt, hrt⟩ := hinf _ hsP hsp k hk
    have hrq := Le.restrict hα hβ hs hrs
    rw [hsr] at hrq
    have hrβ := restrict_dom hα hβ hs hr
    exact ⟨m, hm, hkm, _, hrβ, hrq, _, hrβ, ZFSet.mem_pairSep.mpr ⟨m, hm, _, hrβ, rfl, r, hr, rfl,
      t, ht, hmt, hrt, _, hsP, (tail_union hsr).trans hpu, hrs⟩, le_refl hβ hrβ⟩
  · obtain ⟨m', -, _, -, he, r, hr, rfl, t, ht, hmt, hrt, s, hsP, hsu, hrs⟩ :=
      ZFSet.mem_pairSep.mp hmq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hvP, hvr, -, hvr'⟩ := amalgamate hα hβ hs hr hqq'
    refine hav m hm t ht hmt _ hvP ?_ (hvr'.trans hα hrt) η hη hmη
      (ZFSet.mem_union.mpr (.inl hξq))
    exact le_of_tail_eq hα hβ hp (hvr'.trans hα hrs) (hpu.trans hsu.symm) (hvr.symm ▸ hqp)

theorem tail_eq_empty (h : ∀ z ∈ p, z ∈ restrict p β) : tail p β = ∅ :=
  tail_eq_iff.mpr ⟨fun z hz ↦ .inl (h z hz), fun z hz ↦ (ZFSet.notMem_empty z hz).elim⟩

theorem eq_restrict_of_tail_eq_empty (h : tail p β = ∅) : ∀ z ∈ p, z ∈ restrict p β :=
  fun z hz ↦ ((tail_eq_iff.mp h).1 z hz).resolve_right (ZFSet.notMem_empty z)

/-- The successor step of the induction. -/
theorem narrow_succ (hB : book ∈ V)
    (hF : ZFSet.IsFunc (lmaLambda V) (lmaNicePreorders V) book) (hW : W ∈ V)
    (hα : IsStage V (insert β β)) (h : Narrow V book S W β) :
    Narrow V book S W (insert β β) := by
  intro X hX T hT hc
  have hβα : β ∈ insert β β := ZFSet.mem_insert _ _
  have hβ := hα.down hβα
  have hs := hα.subset_of_mem hβα
  have h1 := aleph1In_mem (M := V)
  have hP := fsDomain_mem (M := V) hα.mem
  have hle := lmaIterLe_mem hB hF hα
  have hβV := hβ.mem
  have hgood := definable3_good h1 hP hle hW
  have hT' : ZFSet.sep (· ∈ β) T ∈ V := sep_mem_of_definable (by zfdef) hT
  refine IsSmall.union hT (singleton_mem hβV) hT'
    (isSmall_of_countable (singleton_mem hβV) (isCountableIn_singleton hβV)) ?_ fun ξ hξ ↦ ?_
  · refine isSmall_of_cover (I := aleph1In V) (R := fun η ξ ↦ ∃ p ∈ fsDomain V (insert β β),
      (∀ z ∈ p, z ∈ restrict p β ∨ z = ZFSet.pair β η) ∧
        Good (aleph1In V) (fsDomain V (insert β β)) (lmaIterLe V book (insert β β)) X W p ξ)
      hT' h1 (hasInjectionIn_refl h1) (by zfdef [hgood]) (fun ξ hξ ↦ ?_) fun η hη U hU hUT hR ↦ ?_
    · obtain ⟨hξT, hξβ⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨-, -, p, hp, hg⟩ := hc ξ hξT
      obtain ⟨-, hpP, hpf, -⟩ := (mem_fsDomain hα.mem).mp hp
      by_cases hd : β ∈ dom p
      · have hv := pair_apply_mem hpf hd
        refine ⟨_, (ZFSet.pair_mem_prod.mp (hpP hv)).2, p, hp, fun z hz ↦ ?_, hg⟩
        obtain ⟨γ, hγ, η, -, rfl⟩ := ZFSet.mem_prod.mp (hpP hz)
        rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
        · exact .inr (congrArg _ (apply_eq_of_mem hpf hz).symm)
        · exact .inl (pair_mem_restrict.mpr ⟨hz, hγ⟩)
      · refine ⟨∅, omega_subset_alephNatIn 1 (zfNat_mem_omega 0), p, hp, fun z hz ↦ .inl ?_, hg⟩
        obtain ⟨γ, hγ, η, -, rfl⟩ := ZFSet.mem_prod.mp (hpP hz)
        rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
        · exact (hd (mem_dom.mpr ⟨_, hz⟩)).elim
        · exact pair_mem_restrict.mpr ⟨hz, hγ⟩
    · have hηV := trans h1 hη
      have hv := pair_mem hβV hηV
      have hsub (u : ZFSet.{u}) (hu : u ∈ V) : ZFSet.sep (fun ξ ↦
          ∃ p ∈ fsDomain V (insert β β), tail p β = u ∧ Good (aleph1In V)
            (fsDomain V (insert β β)) (lmaIterLe V book (insert β β)) X W p ξ) U ∈ V :=
        sep_mem_of_definable (by simp only [tail_eq_iff]; zfdef [hgood]) hU
      have hsm (u : ZFSet.{u}) (hu : u ∈ V) := h.of_tail hB hF hα hβ hs hX hu (hsub u hu)
        fun ξ hξ ↦ by
          obtain ⟨hξU, hp⟩ := ZFSet.mem_sep.mp hξ
          obtain ⟨hξT, hξβ⟩ := ZFSet.mem_sep.mp (hUT hξU)
          exact ⟨(hc ξ hξT).1, hξβ, hp⟩
      refine IsSmall.union hU (hsub _ (empty_mem V)) (hsub _ (singleton_mem hv))
        (hsm _ (empty_mem V)) (hsm _ (singleton_mem hv)) fun ξ hξ ↦ ?_
      obtain ⟨p, hp, hz, hg⟩ := hR ξ hξ
      by_cases hv' : ∀ z ∈ p, z ∈ restrict p β
      · exact .inl (ZFSet.mem_sep.mpr ⟨hξ, p, hp, tail_eq_empty hv', hg⟩)
      · refine .inr (ZFSet.mem_sep.mpr ⟨hξ, p, hp, tail_eq_iff.mpr ⟨fun z h ↦
          (hz z h).imp_right ZFSet.mem_singleton.mpr, fun z h ↦ ?_⟩, hg⟩)
        push Not at hv'
        obtain ⟨w, hw, hw'⟩ := hv'
        obtain rfl := (hz w hw).resolve_left hw'
        obtain rfl := ZFSet.mem_singleton.mp h
        exact ⟨hw, hw'⟩
  · refine (ZFSet.mem_insert_iff.mp (hc ξ hξ).2.1).imp ZFSet.mem_singleton.mpr fun h ↦
      ZFSet.mem_sep.mpr ⟨hξ, h⟩

/-- The hypotheses on the stages in `S` and the relation `W` used by the induction: below any
value at a stage of `S` one can ask for any large number to be related to the value. -/
structure Catching (V : Set ZFSet.{u}) [TransitiveModel V] (book S W : ZFSet.{u}) : Prop where
  /-- Values related to large numbers are available below any value. -/
  ext : ∀ ξ ∈ S, ∀ η ∈ aleph1In V, ∃ k ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, k ∈ m →
    ∃ ζ ∈ aleph1In V, ZFSet.pair m ζ ∈ W ∧ ∀ q ∈ fsDomain V ξ,
      FSNameMem (fsDomain V ξ) (lmaIterLe V book ξ) (apply book ξ) q ζ η

variable {ξ : ZFSet.{u}}

/-- If all conditions in a name are bounded by `ξ ∈ S`, no condition is good for `ξ`. -/
theorem Catching.not_good (hC : Catching V book S W) (hα : IsStage V α) (hξS : ξ ∈ S) (hξ : ξ ∈ α)
    (hX : ∀ m t, t ∈ fsDomain V α → m ∈ ZFSet.omega.{u} → ZFSet.pair m t ∈ X →
      t ∈ fsDomain V ξ)
    (hp : p ∈ fsDomain V α)
    (hg : Good (aleph1In V) (fsDomain V α) (lmaIterLe V book α) X W p ξ) : False := by
  have hσ := hα.down hξ
  have hsub := hα.subset_of_mem hξ
  have hσ' := hα.succ hξ
  have hsub' : insert ξ ξ ⊆ α := fun γ hγ ↦ by
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
    exacts [hξ, hsub hγ]
  have hss : ξ ⊆ insert ξ ξ := fun _ ↦ ZFSet.mem_insert_of_mem _
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In V := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hξV := hσ.mem
  have h1 := aleph1In_mem (M := V)
  -- a condition at stage `ξ + 1` below `p` with a value at `ξ`
  obtain ⟨p', hp', hd, hp'p⟩ : ∃ p' ∈ fsDomain V (insert ξ ξ), ξ ∈ dom p' ∧
      Le V book (insert ξ ξ) p' (restrict p (insert ξ ξ)) := by
    have hpr := restrict_dom hα hσ' hsub' hp
    by_cases hd : ξ ∈ dom p
    · exact ⟨_, hpr, dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hd, ZFSet.mem_insert _ _⟩,
        le_refl hσ' hpr⟩
    · let c : ZFSet.{u} := {ZFSet.pair ξ ∅}
      have hcV : c ∈ V := singleton_mem (pair_mem hξV (empty_mem V))
      have hdc : dom c ⊆ {ξ} := fun γ hγ ↦ by
        obtain ⟨_, h⟩ := mem_dom.mp hγ
        exact ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1
      have hc : c ∈ fsDomain V (insert ξ ξ) := by
        refine (mem_fsDomain hσ'.mem).mpr ⟨hcV, fun z hz ↦ ?_, ⟨fun z hz ↦ ?_, ?_⟩, ?_⟩
        · rw [ZFSet.mem_singleton.mp hz]
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, h0⟩
        · exact ⟨_, _, ZFSet.mem_singleton.mp hz⟩
        · intro γ y z hy hz
          exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2.trans
            (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hz)).2.symm
        · have hf := isFiniteIn_insert hξV (empty_mem V) (isFiniteIn_empty (M := V))
          exact isFiniteIn_of_subset (dom_mem hcV) (insert_mem hξV (empty_mem V))
            (fun γ hγ ↦ ZFSet.mem_insert_iff.mpr (.inl (ZFSet.mem_singleton.mp (hdc hγ)))) hf
      have hcr : restrict c ξ = ∅ := by
        refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
        obtain ⟨hz, γ, hγ, _, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.mem_irrefl ξ ((ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hz)).1 ▸ hγ)
      have hpξ := restrict_dom hα hσ hsub hp
      have hpe : restrict p (insert ξ ξ) = restrict p ξ := by
        ext z
        simp only [mem_restrict]
        refine and_congr_right fun hz ↦ ⟨fun ⟨γ, hγ, y, h⟩ ↦ ?_,
          fun ⟨γ, hγ, h⟩ ↦ ⟨γ, hss hγ, h⟩⟩
        rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
        exacts [(hd (mem_dom.mpr ⟨y, h ▸ hz⟩)).elim, ⟨γ, hγ, y, h⟩]
      have he : Le V book ξ (restrict p ξ) (restrict c ξ) := by
        have h := le_restrict (book := book) hσ
          (ZFSet.mem_insert_of_mem _ (omega_subset_lmaLambda (zfNat_mem_omega 0)) : IsStage V ∅)
          (fun z hz ↦ (ZFSet.notMem_empty z hz).elim) hpξ
        have hr : restrict (restrict p ξ) ∅ = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ by
          obtain ⟨-, γ, hγ, -⟩ := mem_restrict.mp hz
          exact ZFSet.notMem_empty γ hγ
        rwa [hcr, ← hr]
      obtain ⟨h1, -, h2, -⟩ := amalgamate hσ' hσ hss hc he
      refine ⟨_, h1, mem_dom.mpr ⟨∅, ZFSet.mem_union.mpr (.inr (pair_mem_tail.mpr
        ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_irrefl ξ⟩))⟩, hpe ▸ h2⟩
  obtain ⟨-, hpP, hpf, -⟩ := (mem_fsDomain hσ'.mem).mp hp'
  have hη := (ZFSet.pair_mem_prod.mp (hpP (pair_apply_mem hpf hd))).2
  obtain ⟨k, hk, hext⟩ := hC.ext ξ hξS _ hη
  obtain ⟨hvP, hvr, -, hvp⟩ := amalgamate hα hσ' hsub' hp hp'p
  obtain ⟨m, hm, hkm, r, hr, hrv, t, ht, hmt, hrt⟩ := hg.1 _ hvP hvp k hk
  obtain ⟨ζ, hζ, hmζ, hle⟩ := hext m hm hkm
  have hrξ := restrict_dom hα hσ hsub hr
  have hrp : Le V book ξ (restrict r ξ) (restrict p' ξ) := by
    have h := (Le.restrict hα hσ' hsub' hrv).restrict hσ' hσ hss
    rwa [hvr, restrict_restrict_of_subset hss] at h
  obtain ⟨hwP, hwp, -⟩ := lmaIter_succ_amalgamate (hα.sub hξ) hp' hp' hd hd hrξ hζ hrp hrp
    fun _ ↦ ⟨hle _ hrξ, hle _ hrξ⟩
  have hwr : Le V book (insert ξ ξ) (insert (ZFSet.pair ξ ζ) (restrict r ξ)) (restrict r ξ) := by
    have h := le_restrict (book := book) hσ' hσ hss hwP
    have he : restrict (insert (ZFSet.pair ξ ζ) (restrict r ξ)) ξ = restrict r ξ := by
      ext z
      rw [mem_restrict, ZFSet.mem_insert_iff]
      constructor
      · rintro ⟨rfl | h, γ, hγ, y, h'⟩
        · exact (ZFSet.mem_irrefl ξ ((ZFSet.pair_inj.mp h').1 ▸ hγ)).elim
        · exact h
      · exact fun h ↦ ⟨.inr h, (mem_restrict.mp h).2⟩
    rwa [he] at h
  obtain ⟨hzP, -, hzw, hzp⟩ := amalgamate hα hσ' hsub' hp
    (Le.trans hσ' hwp hp'p)
  have htr : Le V book α (restrict r ξ) t := by
    have h := Le.restrict hα hσ hsub hrt
    rw [restrict_self hσ (hX m t ht hm hmt)] at h
    exact h.lift hα hσ hsub
  exact hg.2 m hm t ht hmt _ hzP hzp ((hzw.trans hα (hwr.lift hα hσ' hsub')).trans hα htr) ζ hζ hmζ
    (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)))

/-- Every name can be replaced by a countable one without losing good conditions. -/
def Thin (V : Set ZFSet.{u}) [TransitiveModel V] (book S W α : ZFSet.{u}) : Prop :=
  ∀ X ∈ V, ∃ X' ∈ V, IsCountableIn V X' ∧ ∀ ξ ∈ S, ∀ p ∈ fsDomain V α,
    Good (aleph1In V) (fsDomain V α) (lmaIterLe V book α) X W p ξ →
      Good (aleph1In V) (fsDomain V α) (lmaIterLe V book α) X' W p ξ

/-- If all conditions in a name are bounded by `β`, restrictions to `β` of good conditions are
good. -/
theorem Good.restrict {ξ : ZFSet.{u}} (hα : IsStage V α) (hβ : IsStage V β) (hs : β ⊆ α)
    (hξ : ξ ∈ β) (hX : ∀ m t, t ∈ fsDomain V α → m ∈ ZFSet.omega.{u} → ZFSet.pair m t ∈ X →
      t ∈ fsDomain V β)
    (hp : p ∈ fsDomain V α)
    (hg : Good (aleph1In V) (fsDomain V α) (lmaIterLe V book α) X W p ξ) :
    Good (aleph1In V) (fsDomain V α) (lmaIterLe V book α) X W (Forcing.restrict p β) ξ := by
  have hpr := restrict_dom hα hβ hs hp
  have key {q : ZFSet.{u}} (h : Le V book α q (Forcing.restrict p β)) :
      Le V book β (Forcing.restrict q β) (Forcing.restrict p β) := by
    have := Le.restrict hα hβ hs h
    rwa [restrict_self hβ hpr] at this
  have low {r m t : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u}) (ht : t ∈ fsDomain V α)
      (hmt : ZFSet.pair m t ∈ X)
      (h : Le V book α r t) : Le V book α (Forcing.restrict r β) t := by
    have := Le.restrict hα hβ hs h
    rw [restrict_self hβ (hX m t ht hm hmt)] at this
    exact this.lift hα hβ hs
  refine ⟨fun q hq hqp k hk ↦ ?_, fun m hm t ht hmt r hr hrp hrt η hη hmη hξr ↦ ?_⟩
  · obtain ⟨hsP, hsr, -, hsp⟩ := amalgamate hα hβ hs hp (key hqp)
    obtain ⟨m, hm, hkm, r, hr, hrs, t, ht, hmt, hrt⟩ := hg.1 _ hsP hsp k hk
    have hrq := Le.restrict hα hβ hs hrs
    rw [hsr] at hrq
    obtain ⟨hzP, -, hzr, hzq⟩ := amalgamate hα hβ hs hq hrq
    exact ⟨m, hm, hkm, _, hzP, hzq, t, ht, hmt, hzr.trans hα (low hm ht hmt hrt)⟩
  · obtain ⟨hzP, -, hzr, hzp⟩ := amalgamate hα hβ hs hp (key hrp)
    exact hg.2 m hm t ht hmt _ hzP hzp (hzr.trans hα (low hm ht hmt hrt)) η hη hmη
      (ZFSet.mem_union.mpr (.inl (pair_mem_restrict.mpr ⟨hξr, hξ⟩)))

theorem restrict_eq_of_dom_subset (hα : IsStage V α) (hp : p ∈ fsDomain V α) (h : dom p ⊆ β) :
    ∀ z ∈ p, z ∈ restrict p β := fun z hz ↦ by
  obtain ⟨γ, -, y, -, rfl⟩ := ZFSet.mem_prod.mp (((mem_fsDomain hα.mem).mp hp).2.1 hz)
  exact pair_mem_restrict.mpr ⟨hz, h (mem_dom.mpr ⟨y, hz⟩)⟩

/-- The limit step of the induction. -/
theorem narrow_limit (hB : book ∈ V)
    (hF : ZFSet.IsFunc (lmaLambda V) (lmaNicePreorders V) book) (hW : W ∈ V)
    (hC : Catching V book S W) (hN : Thin V book S W α)
    (hα : IsStage V α) (hne : α ≠ ∅) (hl : ∀ β ∈ α, insert β β ∈ α)
    (h : ∀ β ∈ α, Narrow V book S W β) : Narrow V book S W α := by
  intro X₀ hX₀ T hT hc₀
  obtain ⟨X, hX, hXc, hgX⟩ := hN X₀ hX₀
  have hc : ∀ ξ ∈ T, ξ ∈ S ∧ ξ ∈ α ∧ ∃ p ∈ fsDomain V α,
      Good (aleph1In V) (fsDomain V α) (lmaIterLe V book α) X W p ξ := fun ξ hξ ↦ by
    obtain ⟨h1, h2, p, hp, hg⟩ := hc₀ ξ hξ
    exact ⟨h1, h2, p, hp, hgX ξ h1 p hp hg⟩
  have hw := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hP := fsDomain_mem (M := V) hα.mem
  have hle := lmaIterLe_mem hB hF hα
  have hgood := definable3_good h1 hP hle hW
  -- the indices with a good condition bounded by `β` form a small set
  have small {β : ZFSet.{u}} (hβ : β ∈ α) {U : ZFSet.{u}} (hU : U ∈ V) (hUT : U ⊆ T)
      (hR : ∀ ξ ∈ U, ξ ∈ β ∧ ∃ p ∈ fsDomain V α, (∀ z ∈ p, z ∈ restrict p β) ∧
        Good (aleph1In V) (fsDomain V α) (lmaIterLe V book α) X W p ξ) : IsSmall V U :=
    (h β hβ).of_tail hB hF hα (hα.down hβ) (hα.subset_of_mem hβ) hX (empty_mem V) hU
      fun ξ hξ ↦ by
        obtain ⟨hξβ, p, hp, hz, hg⟩ := hR ξ hξ
        exact ⟨(hc ξ (hUT hξ)).1, hξβ, p, hp, tail_eq_empty hz, hg⟩
  let R (d ξ : ZFSet.{u}) : Prop := ∃ m ∈ ZFSet.omega.{u}, ∃ t ∈ fsDomain V α,
    d = ZFSet.pair m t ∧ ∃ γ ∈ dom t, ξ ∈ insert γ γ ∧ ∃ p ∈ fsDomain V α,
      (∀ z ∈ p, z ∈ restrict p (insert γ γ)) ∧
        Good (aleph1In V) (fsDomain V α) (lmaIterLe V book α) X W p ξ
  by_cases hall : ∀ ξ ∈ T, ∃ d ∈ X, R d ξ
  · refine isSmall_of_cover hT hX (isSmall_of_countable hX hXc)
      (by simp only [R]; zfdef [hgood]) hall fun d hd U hU hUT hR ↦ ?_
    rcases ZFSet.eq_empty_or_nonempty U with rfl | ⟨ξ₀, hξ₀⟩
    · exact hasInjectionIn_of_subset hU (ZFSet.empty_subset _)
    obtain ⟨m, hm, t, ht, rfl, -⟩ := hR ξ₀ hξ₀
    have htV := trans hP ht
    have htf := ((mem_fsDomain hα.mem).mp ht).2.2.2
    refine isSmall_of_cover (I := dom t) (R := fun γ ξ ↦ ξ ∈ insert γ γ ∧ ∃ p ∈ fsDomain V α,
      (∀ z ∈ p, z ∈ restrict p (insert γ γ)) ∧
        Good (aleph1In V) (fsDomain V α) (lmaIterLe V book α) X W p ξ) hU (dom_mem htV)
      (isSmall_of_countable (dom_mem htV) (isCountableIn_of_isFiniteIn (dom_mem htV) htf))
      (by zfdef [hgood]) (fun ξ hξ ↦ ?_) fun γ hγ U' hU' hUU hR' ↦ ?_
    · obtain ⟨m', -, t', -, he, γ, hγ, h⟩ := hR ξ hξ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨γ, hγ, h⟩
    · have hγα := ((mem_fsDomain_iff_dom_subset hα.mem lmaLambda_mem hα.sub).mp ht).2 hγ
      exact small (hl γ hγα) hU' (fun _ h ↦ hUT (hUU h)) hR'
  · push Not at hall
    obtain ⟨ξ₀, hξ₀, hno⟩ := hall
    obtain ⟨-, hξα, p₀, hp₀, hg₀⟩ := hc ξ₀ hξ₀
    obtain ⟨-, hd₀⟩ := (mem_fsDomain_iff_dom_subset hα.mem lmaLambda_mem hα.sub).mp hp₀
    obtain ⟨β₁, hβ₁, hdβ⟩ := lma_exists_bound_finite_subset_limit hα.ord hne hl hd₀
      ((mem_fsDomain hα.mem).mp hp₀).2.2.2
    obtain ⟨β, hβα, hξβ, hdβ⟩ : ∃ β ∈ α, ξ₀ ∈ β ∧ dom p₀ ⊆ β := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hα.ord.mem hξα) (hα.ord.mem hβ₁) with h | rfl | h
      · exact ⟨β₁, hβ₁, h, hdβ⟩
      · exact ⟨_, hl _ hβ₁, ZFSet.mem_insert _ _, fun _ h ↦ ZFSet.mem_insert_of_mem _ (hdβ h)⟩
      · exact ⟨_, hl _ hξα, ZFSet.mem_insert _ _, fun _ h' ↦ ZFSet.mem_insert_of_mem _
          ((hα.ord.mem hξα).isTransitive _ h (hdβ h'))⟩
    have hβ := hα.down hβα
    have hβs := hα.subset_of_mem hβα
    -- all conditions of the name are bounded by `β`
    have hb : ∀ m t, t ∈ fsDomain V α → m ∈ ZFSet.omega.{u} → ZFSet.pair m t ∈ X →
        t ∈ fsDomain V β := fun m t ht hm hmt ↦ by
      obtain ⟨htL, htd⟩ := (mem_fsDomain_iff_dom_subset hα.mem lmaLambda_mem hα.sub).mp ht
      refine (mem_fsDomain_iff_dom_subset hβ.mem lmaLambda_mem hβ.sub).mpr ⟨htL, fun γ hγ ↦ ?_⟩
      by_contra hγβ
      have hsub : β ⊆ insert γ γ := fun δ hδ ↦ by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hα.ord.mem (htd hγ)) (hα.ord.mem hβα)
          with h | rfl | h
        · exact (hγβ h).elim
        · exact ZFSet.mem_insert_of_mem _ hδ
        · exact ZFSet.mem_insert_of_mem _ ((hα.ord.mem (htd hγ)).isTransitive _ h hδ)
      exact hno _ hmt ⟨m, hm, t, ht, rfl, γ, hγ, hsub hξβ, p₀, hp₀,
        restrict_eq_of_dom_subset hα hp₀ fun _ h ↦ hsub (hdβ h), hg₀⟩
    refine small hβα hT (fun _ h ↦ h) fun ξ hξ ↦ ?_
    obtain ⟨hξS, hξα, p, hp, hg⟩ := hc ξ hξ
    have hξβ : ξ ∈ β := by
      by_contra hξβ
      refine hC.not_good hα hξS hξα (fun m t ht hm hmt ↦ ?_) hp hg
      have hξs := hα.down hξα
      obtain ⟨htL, htd⟩ := (mem_fsDomain_iff_dom_subset hβ.mem lmaLambda_mem hβ.sub).mp
        (hb m t ht hm hmt)
      refine (mem_fsDomain_iff_dom_subset hξs.mem lmaLambda_mem hξs.sub).mpr
        ⟨htL, fun γ hγ ↦ ?_⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous hξs.ord hβ.ord with h | rfl | h
      · exact (hξβ h).elim
      · exact htd hγ
      · exact hξs.ord.isTransitive _ h (htd hγ)
    have hpβ := restrict_dom hα hβ hβs hp
    refine ⟨hξβ, _, fsDomain_mono hβ.mem hα.mem hβs hpβ, fun z hz ↦ ?_,
      hg.restrict hα hβ hβs hξβ hb hp⟩
    rwa [restrict_self hβ hpβ]

/-- At every stage a name has good conditions for a small set of indices only. -/
theorem narrow (hB : book ∈ V)
    (hF : ZFSet.IsFunc (lmaLambda V) (lmaNicePreorders V) book) (hW : W ∈ V)
    (hC : Catching V book S W) (hN : ∀ α, IsStage V α → Thin V book S W α) :
    ∀ α, IsStage V α → Narrow V book S W α := by
  intro α
  induction α using ZFSet.inductionOn with
  | h α ih =>
  intro hα
  by_cases hne : α = ∅
  · intro X _ T hT hc
    refine hasInjectionIn_of_subset hT fun ξ hξ ↦ (ZFSet.notMem_empty ξ ?_).elim
    exact hne ▸ (hc ξ hξ).2.1
  by_cases hl : ∀ β ∈ α, insert β β ∈ α
  · exact narrow_limit hB hF hW hC (hN α hα) hα hne hl fun β hβ ↦ ih β hβ (hα.down hβ)
  · push Not at hl
    obtain ⟨β, hβ, hβ'⟩ := hl
    have he : α = insert β β := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hα.succ hβ).ord hα.ord with h | h | h
      · exact (hβ' h).elim
      · exact h.symm
      · rcases ZFSet.mem_insert_iff.mp h with rfl | h
        · exact (ZFSet.mem_irrefl _ hβ).elim
        · exact (ZFSet.mem_irrefl _ (hα.subset_of_mem hβ h)).elim
    subst he
    exact narrow_succ hB hF hW hα (ih β hβ (hα.down hβ))

end Good

end TopologyByExample.Forcing.LargeMASplitting

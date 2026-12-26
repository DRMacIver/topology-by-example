/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Book
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.Constructible.Axioms
import all TopologyByExample.Forcing.HechlerIteration.Reals

/-!
# The trace principle in the generic extension

Use the relation names of MixedIteration.Book as in HechlerQSet.Separate, taking a
stage late enough also for the traces. This gives a model of the two-family
principle for the argument of Dow (1997).

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Tower Book

/-- The trace principle interpreted in a transitive model. -/
@[expose] def PrincipleIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  let O := aleph1In N
  ∀ B ∈ N, ∀ A ∈ N, (∀ i ∈ O, Often fun j ↦ ZFSet.pair i j ∈ B) →
    Traces O B A → ∃ C ∈ N, C ⊆ ZFSet.omega ∧ (∀ i ∈ O, Hits B i (· ∈ C)) ∧
      ∀ I ∈ N, I ⊆ C → Often (· ∈ I) → ∃ j ∈ O, Hits A j (· ∈ I)

variable {M : CTM.{u}} {b : Book M} {G : Set ZFSet.{u}}

private theorem named (hG : IsGeneric (b.poset b.index_top) G)
    {X : ZFSet.{u}} (hX : X ∈ (M.extend _ hG).carrier)
    (hs : X ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ F ∈ fsNicePreorders M.carrier, ∃ γ ∈ aleph2In M.carrier,
      ∀ α, ∀ hα : α ∈ aleph2In M.carrier, γ ∈ α →
        fsEvalRel M.carrier F (genericSet (b.poset (b.index_lt hα)) (b.res G α)) = X := by
  obtain ⟨F, hF, γ, hγ, h⟩ := FilteredBook.exists_name b.mem b.func (Φ := fun _ _ ↦ True)
    (σ := fun _ ↦ ∅) ((PureDelta0.eq 0 0).toPureFormula.of_iff
      fun _ _ _ _ ↦ iff_of_true rfl trivial) (fun _ ↦ empty_mem M.carrier)
    (fun _ _ _ _ _ h ↦ h) (fun _ _ _ _ ↦ trivial) hG hX hs trivial
  exact ⟨F, hF, γ, hγ, fun α hα hγα ↦ (h α hα hγα).2⟩

private theorem solve (hb : Stages b)
    (hh : ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier,
      ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ AtName b F hα)
    (hG : IsGeneric (b.poset b.index_top) G)
    {B A : ZFSet.{u}} (hB : B ∈ (M.extend _ hG).carrier) (hA : A ∈ (M.extend _ hG).carrier)
    (hsB : B ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hsA : A ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (ht : Traces (aleph1In M.carrier) B A) :
    ∃ C ∈ (M.extend _ hG).carrier,
      (∀ i ∈ aleph1In M.carrier, Often (fun k ↦ ZFSet.pair i k ∈ B) → Hits B i (· ∈ C)) ∧
      Inside (M.extend _ hG).carrier (aleph1In M.carrier) A C := by
  obtain ⟨F, hF, γ, hγ, hf⟩ := named hG hB hsB
  obtain ⟨L, hL, δ, hδ, hl⟩ := named hG hA hsA
  obtain ⟨α, hα, hγα, ha⟩ := hh F hF _ (union_mem_of_isOrdinal isOrdinal_aleph2In hγ hδ)
  have hlt {i} (hi : i ∈ aleph2In M.carrier) (h : i ⊆ γ ∪ δ) : i ∈ α := by
    have o := isOrdinal_aleph2In (M := M.carrier)
    rcases (o.mem hi).mem_trichotomous (o.mem hα) with h' | rfl | h'
    exacts [h', (ZFSet.mem_irrefl _ (h hγα)).elim, (ZFSet.mem_asymm hγα (h h')).elim]
  have hi := b.index_lt hα
  have hj := b.index_succ hα
  have hs : α ⊆ insert α α := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hD := res_generic b.index_top hj (b.index_subset hj) hG
  have hK := res_generic hj hi hs hD
  have hr := res_res (G := G) hj hi hs
  have hc := ha _ hK
  have he := hf α hα (hlt hγ fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  have he' := hl α hα (hlt hδ fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
  rw [← hr] at he he'
  rw [he] at hc
  have hAK : A ∈ (M.extend _ hK).carrier := he' ▸
    fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem)
      hL (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨C, hC, ho, hn⟩ := (successor hα (hb α hα).1 hD hK hc hAK).2 ht
  exact ⟨C, extend_mono b.index_top hj (b.index_subset hj) hG hD hC, ho,
    preserve_inside hb hj hG hD (extend_mono hj hi hs hD hK hAK) hC hn⟩

/-- There is a countable transitive model of the trace principle. -/
theorem model : ∃ N : CTM.{u}, PrincipleIn N.carrier := by
  obtain ⟨M, -, hgch, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨b, hb, hh⟩ := schedule M hgch
  obtain ⟨G, hG, -⟩ := exists_generic M (b.poset b.index_top) (b.poset b.index_top).one_mem_P
  refine ⟨M.extend _ hG, ?_⟩
  unfold PrincipleIn
  rw [ccc_aleph1In_eq M _ (fsIter_hasCCC M b.mem b.func _ b.index_top) hG]
  intro O B hB A hA ho ht
  let Q := ZFSet.prod O O
  have hO : O ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem aleph1In_mem
  have hQ : Q ∈ (M.extend _ hG).carrier := prod_mem hO hO
  have sub {X : ZFSet.{u}} : X ∩ Q ⊆ Q := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have mem {X i j : ZFSet.{u}} (hi : i ∈ O) (hj : j ∈ ZFSet.omega.{u}) (h : ZFSet.pair i j ∈ X) :
      ZFSet.pair i j ∈ X ∩ Q :=
    ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr ⟨hi, omega_subset_aleph1In hj⟩⟩
  obtain ⟨C, hC, hc, hn⟩ := solve hb hh hG (inter_mem hB hQ) (inter_mem hA hQ) sub sub
    fun i hi j hj hlt h ↦ ht i hi j hj hlt (h.mono fun _ hk h ↦
      ⟨(ZFSet.mem_inter.mp h.1).1, fun hm ↦ h.2 (mem hj hk hm)⟩)
  refine ⟨C ∩ ZFSet.omega, inter_mem hC omega_mem, ?_, fun i hi ↦ ?_, ?_⟩
  · exact fun _ h ↦ (ZFSet.mem_inter.mp h).2
  · exact (hc i hi ((ho i hi).mono fun _ hj ↦ mem hi hj)).mono fun _ hj h ↦
      ⟨(ZFSet.mem_inter.mp h.1).1, ZFSet.mem_inter.mpr ⟨h.2, hj⟩⟩
  · intro I hI hs h
    obtain ⟨ξ, hξ, hx⟩ := hn I hI (fun _ h ↦ (ZFSet.mem_inter.mp (hs h)).1) h
    have hj := succ_mem_aleph1 hξ
    exact ⟨_, hj, (hx _ hj (ZFSet.mem_insert _ _)).mono fun _ _ h ↦
      ⟨(ZFSet.mem_inter.mp h.1).1, h.2⟩⟩

end TopologyByExample.Forcing.Dow

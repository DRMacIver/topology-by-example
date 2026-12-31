/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideLabels
public import TopologyByExample.Forcing.RandomTreeIteration.Reals
public import TopologyByExample.Forcing.CanjarNodes.Values
import TopologyByExample.Forcing.MartinAxiom.CentredColours

/-!
# Adding sequences avoiding narrow sets in the iteration for covered nodes

If the free stages have a clustered colouring then the whole iteration is
tempered. The narrow-set forcing meets this requirement and makes the
covering and uniformity numbers of the meagre ideal large.

This file was written by Codex (OpenAI's AI model), adapting work by Claude (Anthropic's AI model),
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel HechlerSouslin Hechler PnRows

/-- Padding an order to its own domain leaves it unchanged. -/
theorem HechlerSouslin.pad_self {o R : ZFSet.{u}} (h0 : ∅ ∈ o) (h : R ⊆ ZFSet.prod o o) :
    pad o R o = R := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
    simpa only [ret_of_mem ha, ret_of_mem hb] using ((pair_mem_pad h0).mp hz).2.2
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h hz)
    exact (pair_mem_pad h0).mpr ⟨ha, hb, by rwa [ret_of_mem ha, ret_of_mem hb]⟩

namespace CanjarQSet

variable {M : CTM.{u}} {d : EscapeData.{u}} {B : Book M} {L J : ZFSet.{u}}

/-- Clustered free stages suffice. The other two types of stages have linked
colourings or countable traces. -/
theorem TaskBook.isTempered {P : Set ZFSet.{u} → ZFSet.{u} → Prop} (h : TaskBook B d P)
    (hc : ∀ {N : Set ZFSet.{u}} [TransitiveModel N], M.carrier ⊆ N →
      ∀ {R}, P N R → ∃ c ∈ N, Clustered N (aleph1In M.carrier) R c) :
    (fsFrame M.carrier).IsTempered B.mem B.func d := by
  refine fun β hβ ↦ ⟨h.good β hβ, fun K hK ↦ ?_⟩
  obtain ⟨F, -, h'⟩ := h.stage β hβ
  have hk := h' K hK
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hr : B.rel hβ K ∈ (M.extend _ hK).carrier := fsEvalRel_mem_ext
    (N := (M.extend _ hK).carrier) hs (apply_mem_codomain B.func hβ)
      (genericSet_mem_genericExtension _ hK.toIsFilter)
  have hrp := (pad_self (omega_subset_aleph1In ZFSet.omega_zero) hk.subset).symm
  by_cases hn : Nice d (finSubsetsIn M.carrier (aleph1In M.carrier)) ∅ False
      (M.extend _ hK).carrier (B.listed (B.index_lt hβ) F K)
  · refine .inr ⟨_, hr, hk.subset, hrp, .inl ?_⟩
    rw [hk.use hn]
    obtain ⟨c, hc, e, he, -, ⟨hl, -⟩ | ⟨hf, -⟩⟩ := hn
    · exact ⟨c, hc, e, he, hl⟩
    · exact hf.elim
  by_cases hS : IsSouslinOrder (M.extend _ hK).carrier (aleph1In M.carrier)
      (B.listed (B.index_lt hβ) F K)
  · exact .inr ⟨_, hr, hk.subset, hrp, .inr ⟨hk.ccc.ccc, (hk.destroy hS).1⟩⟩
  exact .inl (hc hs (hk.add hS hn))

/-- At a free stage add a sequence avoiding the ground narrow sets. -/
@[expose] def addsNarrow (M : CTM.{u}) (L : ZFSet.{u}) (N : Set ZFSet.{u}) (R : ZFSet.{u}) :
    Prop :=
  ∃ e ∈ N, Narrow.IsCopy N ZFSet.omega natSeqs L R (aleph1In M.carrier) e

/-- The narrow-set order is a definable centred choice. -/
theorem centredChoice_narrow (hL : L ∈ M.carrier) : CentredChoice M (addsNarrow M L) := by
  constructor
  · obtain ⟨Φ, hΦ, he⟩ := Narrow.exists_property.{u}
    exact ⟨_, pair_mem omega_mem (pair_mem natSeqs_mem hL), Φ, hΦ,
      fun T _ hs R ↦ he T _ R _ (hs hL)⟩
  intro N _ hMN h1 hch
  obtain ⟨R, hR, hRs, e, he, hk⟩ := Narrow.exists_isCopy hch (hMN hL)
  have hO := aleph1In_mem (M := N)
  have h0 : ∅ ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨R, hR, h1 ▸ ?_, e, he, h1 ▸ hk⟩
  refine isCentredOrder_of_isSigmaCentred hR hRs (fun _ h ↦ hk.refl h)
    (fun _ h ↦ hk.le_zero h0 h) ?_ ?_
  · intro i j k a b
    obtain ⟨hi, hj⟩ := ZFSet.pair_mem_prod.mp (hRs a)
    exact hk.trans hi hj (ZFSet.pair_mem_prod.mp (hRs b)).2 a b
  · intro P hP hle
    obtain ⟨c, hc, hcl, -, hC⟩ := hk.exists_clustered (hMN hL) hO he
    refine isSigmaCentredIn_of_colours (M := N) P (hP ▸ hO) hc (hP ▸ hcl.func) ?_
    rw [hP, hle]
    exact fun n _ A hA hAn ↦ hC {ξ | ξ ∈ A} ((mem_finSubsetsIn_iff hO).mp hA).2 n hAn

/-- With narrow sets at free stages, the iteration is tempered. -/
theorem TaskBook.narrow_tempered (h : TaskBook B d (addsNarrow M L)) (hL : L ∈ M.carrier) :
    (fsFrame M.carrier).IsTempered B.mem B.func d := by
  refine h.isTempered ?_
  rintro N _ hs R ⟨e, he, hk⟩
  obtain ⟨c, hc, hcl, -⟩ := hk.exists_clustered (hs hL) (hs aleph1In_mem) he
  exact ⟨c, hc, hcl⟩

/-- Sequences avoiding narrow sets occur cofinally often. -/
theorem TaskBook.largeCategory (h : TaskBook B d (addsNarrow M (Narrow.levels J)))
    (hw : d.W = aleph1In M.carrier) (hJ : J ∈ M.carrier)
    (hi : IsInjection rndBinSeqs ZFSet.omega J)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier :=
  Narrow.not_meagreUniformity_and_not_meagreCovering hJ hi (Narrow.levels_mem hJ)
    (h.late_choice hw) hG

end CanjarQSet

end TopologyByExample.Forcing

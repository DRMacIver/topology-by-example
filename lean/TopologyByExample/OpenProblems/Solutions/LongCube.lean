/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver (adapted portions)
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import Mathlib.Order.CompleteLattice.PiLex
import Mathlib.SetTheory.Cardinal.Regular

/-!
# A large compact linear continuum

Use the lexicographic Hilbert cube construction of
`Spaces/LexicographicHilbertCube.lean` with an arbitrary long well-ordered
index set. The proof of density adapts the one in that file. Completeness
gives compactness and the intermediate value theorem gives fixed points.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.LongCube

open FrontierMined

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType
private def X := Lex (J → unitInterval)

private noncomputable instance : CompleteLinearOrder X :=
  inferInstanceAs (CompleteLinearOrder (Lex (J → unitInterval)))

private noncomputable instance : TopologicalSpace X := Preorder.topology _
private instance : OrderTopology X := ⟨rfl⟩

private instance : DenselyOrdered X := by
  constructor
  rintro a b ⟨n, hn, hab⟩
  obtain ⟨t, hat, htb⟩ := exists_between hab
  refine ⟨toLex (Function.update (fun k ↦ b k) n t), ⟨n, ?_, ?_⟩, ⟨n, ?_, ?_⟩⟩
  · intro j hj
    simpa [Function.update_of_ne hj.ne] using hn j hj
  · simpa using hat
  · intro j hj
    simp [Function.update_of_ne hj.ne]
  · simpa using htb

private instance : PreconnectedSpace X := by
  constructor
  simpa using (isPreconnected_Icc (a := (⊥ : X)) (b := ⊤))

private theorem size : ¬ #X ≤ 2 ^ 𝔠 := by
  have h : 2 ^ 𝔠 < #J := by
    rw [mk_ord_toType]
    exact Order.lt_succ _
  let f (i : J) : X := toLex (fun j ↦ if i = j then 1 else 0)
  have hf : Function.Injective f := by
    intro i j e
    by_contra hne
    have hh := congrFun (congrArg ofLex e) j
    simp [f,hne] at hh
  exact (h.trans_le (mk_le_of_injective hf)).not_ge

private theorem ordered : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  ⟨inferInstance,inferInstance⟩

private theorem fixed : FixedPointProperty X :=
  ⟨fun _ hf ↦ intermediate_value_univ₂ (a := ⊤) (b := ⊥) hf continuous_id le_top bot_le⟩

/-- TBE-OP-9497. The large linear continuum has the fixed point property. -/
public theorem op9497 : Curated100Frontier9497 :=
  ⟨X,inferInstance,fixed,ordered,size⟩

/-- TBE-OP-9710. The large linear continuum is countably compact. -/
public theorem op9710 : Curated100Frontier9710 :=
  ⟨X,inferInstance,inferInstance,ordered,size⟩

/-- TBE-OP-9758. The large linear continuum is compact. -/
public theorem op9758 : Curated100Frontier9758 :=
  ⟨X,inferInstance,inferInstance,ordered,size⟩

/-- TBE-OP-10239. The large linear continuum is connected. -/
public theorem op10239 : Curated100Frontier10239 :=
  ⟨X,inferInstance,inferInstance,ordered,size⟩

/-- TBE-OP-10366. The large linear continuum is Lindelöf. -/
public theorem op10366 : Curated100Frontier10366 :=
  ⟨X,inferInstance,inferInstance,ordered,size⟩

/-- TBE-OP-10367. The large linear continuum is σ-compact and locally compact. -/
public theorem op10367 : Curated100Frontier10367 :=
  ⟨X,inferInstance,ordered,⟨inferInstance,inferInstance⟩,size⟩

/-- TBE-OP-10495. The large linear continuum is σ-compact. -/
public theorem op10495 : Curated100Frontier10495 :=
  ⟨X,inferInstance,ordered,inferInstance,size⟩

end TopologyByExample.OpenProblems.Solutions.LongCube

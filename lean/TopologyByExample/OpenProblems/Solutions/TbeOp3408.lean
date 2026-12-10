/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Finsupp.Fintype
public import Mathlib.Basic.Denumerable

/-!
# TBE-OP-3408: every countable graph is an induced subgraph of the complementation graph

Watson (in *Open Problems in Topology*, eds. van Mill and Reed, 1990, Chapter 4, §12,
Problem 101, printed p. 67, read directly) asks whether the graph on the topologies on the
integers, with an edge between two topologies exactly when they are complementary in the lattice
of topologies, contains a copy of every countable graph. The answer is yes, even for induced copies
(`TopologyByExample.OpenProblems.Solutions.TbeOp3408.proved`). Mathlib orders topologies the other
way round (`⊥` is the discrete topology and `⊓` the classical join), but the pair of conditions
`t ⊓ s = ⊥` and `t ⊔ s = ⊤` is symmetric under this reversal, so it is exactly complementarity.

For a subgroup `H` of an abelian group `W`, the *coset topology* `cosetTopology H` has as open
sets the unions of cosets of `H`. If `H ∩ K = 0` and `H + K = W`, the coset topologies of `H` and
`K` are complementary (`isCompl_of`); if `H ∩ K ≠ 0` they are not (`not_inf_eq_bot`). Given a
countable graph with vertex set `V`, an injection `e : V → ℚ` and the index set `J` consisting of
one distinguished coordinate and one coordinate for each ordered pair of distinct non-adjacent
vertices, each vertex `v` gets a subgroup `H v` of `J →₀ ℚ × ℚ`: at each coordinate, the line
through the origin with slope `e v`, except that at the coordinate of a pair `(a, b)` the vertex
`b` gets the slope `e a`. Adjacent vertices then have different slopes everywhere, and
non-adjacent ones share a line at their own coordinate. The topologies are moved to `ℕ` along a
bijection.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean; no published source recording this answer was found. The argument is
elementary for the question as printed. Not claimed as new (it may well be known); not checked by
a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3408

section Coset

variable {W : Type*} [AddCommGroup W]

/-- The topology whose open sets are the unions of cosets of the subgroup `H`. -/
@[instance_reducible]
def cosetTopology (H : AddSubgroup W) : TopologicalSpace W where
  IsOpen U := ∀ w ∈ U, ∀ h ∈ H, w + h ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hs ht w hw h hh := ⟨hs w hw.1 h hh, ht w hw.2 h hh⟩
  isOpen_sUnion S hS w hw h hh := by
    obtain ⟨s, hs, hws⟩ := hw
    exact ⟨s, hs, hS s hs w hws h hh⟩

/-- The coset topology of a smaller subgroup is finer. -/
theorem cosetTopology_le {H K : AddSubgroup W} (hKH : K ≤ H) :
    cosetTopology K ≤ cosetTopology H :=
  TopologicalSpace.le_def.2 fun _ hU w hw h hh ↦ hU w hw h (hKH hh)

/-- A coset topology is discrete only for the trivial subgroup. -/
theorem eq_zero_of_cosetTopology_eq_bot {H : AddSubgroup W} (hH : cosetTopology H = ⊥)
    {h : W} (hh : h ∈ H) : h = 0 := by
  have : IsOpen[cosetTopology H] ({0} : Set W) := by
    rw [hH]; exact @isOpen_discrete W (⊥ : TopologicalSpace W) (discreteTopology_bot W) {0}
  simpa using this 0 rfl h hh

/-- A subgroup is determined by its coset topology. -/
theorem cosetTopology_injective : Injective (cosetTopology (W := W)) := by
  have key : ∀ H K : AddSubgroup W, cosetTopology H = cosetTopology K → K ≤ H := by
    intro H K hHK k hk
    have hopen : IsOpen[cosetTopology K] (H : Set W) := by
      rw [← hHK]; exact fun w hw h hh ↦ H.add_mem hw hh
    simpa using hopen 0 H.zero_mem k hk
  exact fun H K hHK ↦ le_antisymm (key K H hHK.symm) (key H K hHK)

/-- Complementary subgroups give complementary coset topologies. -/
theorem isCompl_of {H K : AddSubgroup W} (hi : ∀ w ∈ H, w ∈ K → w = 0)
    (hs : ∀ w, ∃ a ∈ H, ∃ b ∈ K, w = a + b) :
    cosetTopology H ⊓ cosetTopology K = ⊥ ∧ cosetTopology H ⊔ cosetTopology K = ⊤ := by
  refine ⟨eq_bot_of_singletons_open fun w ↦ ?_, le_antisymm le_top ?_⟩
  · have hH : IsOpen[cosetTopology H] {x | x - w ∈ H} := fun x hx h hh ↦ by
      simpa [add_sub_right_comm] using H.add_mem hx hh
    have hK : IsOpen[cosetTopology K] {x | x - w ∈ K} := fun x hx h hh ↦ by
      simpa [add_sub_right_comm] using K.add_mem hx hh
    have hHK := @IsOpen.inter W (cosetTopology H ⊓ cosetTopology K) _ _
      (TopologicalSpace.le_def.1
        (inf_le_left : cosetTopology H ⊓ cosetTopology K ≤ cosetTopology H) _ hH)
      (TopologicalSpace.le_def.1
        (inf_le_right : cosetTopology H ⊓ cosetTopology K ≤ cosetTopology K) _ hK)
    convert hHK using 1
    ext x
    simp only [mem_singleton_iff, mem_inter_iff]
    exact ⟨fun h ↦ by simp [h], fun h ↦ sub_eq_zero.1 (hi _ h.1 h.2)⟩
  · refine TopologicalSpace.le_def.2 fun U hU ↦ (TopologicalSpace.isOpen_top_iff U).2 ?_
    rw [isOpen_sup] at hU
    rcases U.eq_empty_or_nonempty with h | ⟨x, hx⟩
    · exact Or.inl h
    refine Or.inr (eq_univ_of_forall fun y ↦ ?_)
    obtain ⟨a, ha, b, hb, hab⟩ := hs (y - x)
    have := hU.2 _ (hU.1 x hx a ha) b hb
    rwa [add_assoc, ← hab, add_sub_cancel] at this

/-- Subgroups meeting in a nonzero element give coset topologies that are not complementary. -/
theorem not_inf_eq_bot {H K : AddSubgroup W} {w : W} (hw : w ≠ 0) (hH : w ∈ H) (hK : w ∈ K) :
    ¬ cosetTopology H ⊓ cosetTopology K = ⊥ := fun h ↦ by
  have hle : cosetTopology (H ⊓ K) ≤ cosetTopology H ⊓ cosetTopology K :=
    le_inf (cosetTopology_le inf_le_left) (cosetTopology_le inf_le_right)
  rw [h, le_bot_iff] at hle
  exact hw (eq_zero_of_cosetTopology_eq_bot hle ⟨hH, hK⟩)

end Coset

section Transport

/-- Moving topologies along an equivalence is an order isomorphism of the lattices of
topologies. -/
def transport {α β : Type*} (σ : α ≃ β) : TopologicalSpace α ≃o TopologicalSpace β where
  toFun t := t.coinduced σ
  invFun t := t.coinduced σ.symm
  left_inv t := by
    change (t.coinduced σ).coinduced σ.symm = t
    rw [coinduced_compose, σ.symm_comp_self, coinduced_id]
  right_inv t := by
    change (t.coinduced σ.symm).coinduced σ = t
    rw [coinduced_compose, σ.self_comp_symm, coinduced_id]
  map_rel_iff' {s t} := by
    refine ⟨fun h ↦ ?_, fun h ↦ coinduced_mono h⟩
    have := coinduced_mono (f := σ.symm) h
    simp only [Equiv.coe_fn_mk, coinduced_compose, σ.symm_comp_self, coinduced_id] at this
    exact this

end Transport

section Graph

variable {V : Type} (E : V → V → Prop)

/-- The coordinates: one distinguished coordinate, and one for each ordered pair of distinct
non-adjacent vertices. -/
abbrev Coord := Option {p : V × V // p.1 ≠ p.2 ∧ ¬ E p.1 p.2}

open Classical in
/-- The slope given to the vertex `v` at a coordinate. -/
noncomputable def slope (e : V → ℚ) (v : V) : Coord E → ℚ
  | none => e v
  | some p => if v = p.val.snd then e p.val.fst else e v

/-- The subgroup of `Coord E →₀ ℚ × ℚ` of the vertex `v`: at every coordinate, the line through
the origin with the slope of `v`. -/
def lineSubgroup (e : V → ℚ) (v : V) : AddSubgroup (Coord E →₀ ℚ × ℚ) where
  carrier := {w | ∀ j, (w j).2 = slope E e v j * (w j).1}
  add_mem' {a b} ha hb j := by simp [ha j, hb j, mul_add]
  zero_mem' j := by simp
  neg_mem' {a} ha j := by simp [ha j]

variable {E}

/-- A point of the line of `v` at a single coordinate lies in the subgroup of `v`. -/
theorem single_mem_lineSubgroup {e : V → ℚ} {v : V} {j : Coord E} {x : ℚ} :
    Finsupp.single j (x, slope E e v j * x) ∈ lineSubgroup E e v := by
  intro i
  rcases eq_or_ne j i with rfl | h
  · simp
  · simp [h]

/-- Adjacent vertices have different slopes at every coordinate. -/
theorem slope_ne {e : V → ℚ} (he : Injective e) (hs : ∀ u v, E u v → E v u) {u v : V}
    (huv : E u v) (hne : u ≠ v) (j : Coord E) : slope E e u j ≠ slope E e v j := by
  rcases j with _ | ⟨⟨a, b⟩, hab, hn⟩
  · exact he.ne hne
  simp only [slope]
  split_ifs with h1 h2 h2
  · exact absurd (h1.trans h2.symm) hne
  · intro h; subst h1; exact hn (he h ▸ hs _ _ huv)
  · intro h; subst h2; exact hn (he h.symm ▸ huv)
  · exact he.ne hne

/-- Vertices with different slopes everywhere have subgroups meeting only in `0`. -/
theorem inter_eq_zero {e : V → ℚ} {u v : V} (hsl : ∀ j, slope E e u j ≠ slope E e v j)
    {w : Coord E →₀ ℚ × ℚ} (hu : w ∈ lineSubgroup E e u) (hv : w ∈ lineSubgroup E e v) :
    w = 0 := by
  ext j
  · have h := (hu j).symm.trans (hv j)
    rw [← sub_eq_zero, ← sub_mul, mul_eq_zero] at h
    exact h.resolve_left (sub_ne_zero.2 (hsl j))
  · have h := (hu j).symm.trans (hv j)
    rw [← sub_eq_zero, ← sub_mul, mul_eq_zero] at h
    simp [hu j, h.resolve_left (sub_ne_zero.2 (hsl j))]

/-- Vertices with different slopes everywhere have subgroups spanning the whole group. -/
theorem mem_sup {e : V → ℚ} {u v : V} (hsl : ∀ j, slope E e u j ≠ slope E e v j)
    (w : Coord E →₀ ℚ × ℚ) : w ∈ lineSubgroup E e u ⊔ lineSubgroup E e v := by
  induction w using Finsupp.induction_linear with
  | zero => exact zero_mem _
  | add f g hf hg => exact add_mem hf hg
  | single j p =>
    obtain ⟨x, y⟩ := p
    set r := slope E e u j
    set s := slope E e v j
    have hrs : r - s ≠ 0 := sub_ne_zero.2 (hsl j)
    set α := (y - s * x) / (r - s)
    have hsplit : Finsupp.single j (x, y) =
        Finsupp.single j (α, r * α) + Finsupp.single j (x - α, s * (x - α)) := by
      rw [← Finsupp.single_add]
      congr 1
      have hα : (r - s) * α = y - s * x := mul_div_cancel₀ _ hrs
      ext
      · simp
      · change y = r * α + s * (x - α)
        linear_combination -hα
    rw [hsplit]
    exact add_mem (AddSubgroup.mem_sup_left single_mem_lineSubgroup)
      (AddSubgroup.mem_sup_right single_mem_lineSubgroup)

end Graph

open TopologyByExample.OpenProblems.Opit1SetTheoretic

/-- **TBE-OP-3408** (Watson, Problem 101), answered positively: every countable simple graph is
an induced subgraph of the graph of topologies on `ℕ` with complementary topologies adjacent. -/
theorem proved : WatsonComplementationGraphUniversalCountable := by
  intro V E hV hirr hsymm
  obtain ⟨n, hn⟩ := Countable.exists_injective_nat V
  set e : V → ℚ := fun v ↦ (n v : ℚ)
  have he : Injective e := fun a b h ↦ hn (Nat.cast_injective (R := ℚ) h)
  let : Encodable (Coord E →₀ ℚ × ℚ) := Encodable.ofCountable _
  let := Denumerable.ofEncodableOfInfinite (Coord E →₀ ℚ × ℚ)
  set T := transport (Denumerable.eqv (Coord E →₀ ℚ × ℚ))
  set τ : V → TopologicalSpace (Coord E →₀ ℚ × ℚ) := fun v ↦ cosetTopology (lineSubgroup E e v)
  have hbase (v : V) : Finsupp.single none (1, e v) ∈ lineSubgroup E e v := by
    have := single_mem_lineSubgroup (E := E) (e := e) (v := v) (j := none) (x := 1)
    simpa [slope] using this
  refine ⟨fun v ↦ T (τ v), fun u v huv ↦ ?_, fun u v ↦ ?_⟩
  · by_contra hne
    have h := cosetTopology_injective (T.injective huv) ▸ hbase u
    have := h none
    simp [slope] at this
    exact hne (he (by linarith))
  rw [← T.map_inf, ← T.map_sup, ← T.map_bot, ← T.map_top, T.injective.eq_iff,
    T.injective.eq_iff]
  constructor
  · intro huv
    have hne : u ≠ v := fun h ↦ hirr u (h ▸ huv)
    have hsl := slope_ne he hsymm huv hne
    refine isCompl_of (fun w hu hv ↦ inter_eq_zero hsl hu hv) fun w ↦ ?_
    exact AddSubgroup.mem_sup.1 (mem_sup hsl w) |>.imp fun a ⟨ha, b, hb, h⟩ ↦ ⟨ha, b, hb, h.symm⟩
  · rintro ⟨hinf, -⟩
    by_contra huv
    by_cases hne : u = v
    · subst hne
      exact not_inf_eq_bot (w := Finsupp.single none (1, e u)) (by simp) (hbase u) (hbase u) hinf
    · set j : Coord E := some ⟨(u, v), hne, huv⟩
      have hj : slope E e v j * 1 = slope E e u j * 1 := by simp [j, slope, hne]
      refine not_inf_eq_bot (w := Finsupp.single j (1, slope E e u j * 1)) (by simp)
        single_mem_lineSubgroup ?_ hinf
      rw [← hj]
      exact single_mem_lineSubgroup

end TopologyByExample.OpenProblems.Solutions.TbeOp3408

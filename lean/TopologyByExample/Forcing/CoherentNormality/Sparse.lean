/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentNormality.Decide
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.CoherentNormality.Dichotomy
import TopologyByExample.Forcing.CoherentNormality.Finite
import TopologyByExample.Forcing.CoherentNormality.Thread
import TopologyByExample.Forcing.CoherentTree.Antichains
import TopologyByExample.Forcing.Combinatorics.UncountableFamilies
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreePoset.Nodes

/-!
# Conflicts between nodes deciding the sections of a relation

Let `S` be a coherent Souslin tree. We consider triples of a countable ordinal `a`, a minimal node
`s` deciding the section at `a` of the relation read from a set `E`, and a natural number `m`. The
triple of `a`, `s` and `m` is in conflict with the triple of `c`, `t` and `n` if `a ≠ c` and `s`
puts the triple of `a`, `m` and `c` into the relation.

In the extension by a branch of `S`, any two uncountable sets of triples have uncountable subsets
such that each member of the first subset is in conflict with only countably many members of the
second one, in either order. If this fails then by the dichotomy for relations there is an
uncountable set of ordinals whose finite subsets have uncountably many common relatives. The nodes
of these converge to a branch with the same extension, and in the relation read from this branch the
set is centred, which contradicts the hypotheses on this relation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel CoherentTree SouslinPair

/-- The code of the triple of an ordinal, a node and a natural number. -/
@[expose] def code (a s m : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair (ZFSet.pair a s) m

/-- The triples of an ordinal, a minimal node deciding its section and a natural number. -/
@[expose] def triples (N : CTM.{u}) (S E s₀ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (nodes N S E s₀) ZFSet.omega

/-- The relation of conflict between triples. -/
@[expose] def conflicts (N : CTM.{u}) (S E s₀ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ a ∈ aleph1In N.carrier, ∃ s ∈ S, ∃ m ∈ ZFSet.omega,
    ∃ c ∈ aleph1In N.carrier, ∃ t ∈ S, ∃ n ∈ ZFSet.omega,
      z = ZFSet.pair (code a s m) (code c t n) ∧ a ≠ c ∧ Puts E s a m c)
    (ZFSet.prod (triples N S E s₀) (triples N S E s₀))

/-- Codes of triples are equal if and only if the triples are. -/
theorem code_inj {a s m a' s' m' : ZFSet.{u}} (h : code a s m = code a' s' m') :
    a = a' ∧ s = s' ∧ m = m' := by
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h₃, h₄⟩ := ZFSet.pair_inj.mp h₁
  exact ⟨h₃, h₄, h₂⟩

variable {N : CTM.{u}} {S E s₀ : ZFSet.{u}}

/-- Membership in the set of triples. -/
theorem code_mem_triples {a s m : ZFSet.{u}} :
    code a s m ∈ triples N S E s₀ ↔ ZFSet.pair a s ∈ nodes N S E s₀ ∧ m ∈ ZFSet.omega :=
  ZFSet.pair_mem_prod

/-- The members of the set of triples are codes. -/
theorem exists_code {x : ZFSet.{u}} (hx : x ∈ triples N S E s₀) : ∃ a ∈ aleph1In N.carrier,
    ∃ s ∈ S, ∃ m ∈ ZFSet.omega, x = code a s m := by
  obtain ⟨y, hy, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨-, a, ha, s, hs, rfl, -⟩ := ZFSet.mem_sep.mp hy
  exact ⟨a, ha, s, hs, m, hm, rfl⟩

/-- Membership in the relation of conflict. -/
theorem pair_mem_conflicts {a s m c t n : ZFSet.{u}} :
    ZFSet.pair (code a s m) (code c t n) ∈ conflicts N S E s₀ ↔ code a s m ∈ triples N S E s₀ ∧
      code c t n ∈ triples N S E s₀ ∧ a ≠ c ∧ Puts E s a m c := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨hp, a', _, s', _, m', _, c', _, t', _, n', _, he, h⟩ ↦ ?_,
    fun ⟨h, h', hr⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨h, h'⟩, ?_⟩⟩
  · obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl, rfl⟩ := code_inj h₁
    obtain ⟨rfl, rfl, rfl⟩ := code_inj h₂
    exact ⟨(ZFSet.pair_mem_prod.mp hp).1, (ZFSet.pair_mem_prod.mp hp).2, h⟩
  · obtain ⟨h₁, hm⟩ := code_mem_triples.mp h
    obtain ⟨h₂, hn⟩ := code_mem_triples.mp h'
    obtain ⟨ha, hs, -⟩ := mem_nodes.mp h₁
    obtain ⟨hc, ht, -⟩ := mem_nodes.mp h₂
    exact ⟨a, ha, s, hs, m, hm, c, hc, t, ht, n, hn, rfl, hr⟩

variable {hS : S ∈ N.carrier} {hT : IsBinarySouslinTreeIn N.carrier S} {b : Set ZFSet.{u}}

/-- A set is countable if a definable relation maps it to a countable set with countable fibres. -/
theorem countable_of_fibres {K : Set ZFSet.{u}} [TransitiveModel K] {A I : ZFSet.{u}} (hA : A ∈ K)
    (hI : I ∈ K) (hc : IsCountableIn K I) {F : ZFSet.{u} → ZFSet.{u} → Prop}
    (hF : Definable2 K F) (h : ∀ x ∈ A, ∃ i ∈ I, F x i)
    (hf : ∀ i ∈ I, IsCountableIn K (ZFSet.sep (fun x ↦ F x i) A)) : IsCountableIn K A := by
  by_contra hu
  obtain ⟨i, hi, h'⟩ := exists_uncountable_class hA hI hc hu hF h
  exact h' (hf i hi)

namespace ColourReading

variable {R : Set ZFSet.{u} → ZFSet.{u}} (r : ColourReading N hS hT E s₀ R)

local notation "κ" => aleph1In N.carrier

local notation "X" => triples N S E s₀

local notation "D" => conflicts N S E s₀

include r

/-- The set of triples belongs to the ground model. -/
theorem triples_mem : X ∈ N.carrier := prod_mem r.nodes_mem omega_mem

/-- The relation of conflict belongs to the ground model. -/
theorem conflicts_mem : D ∈ N.carrier := by
  have hE := r.mem
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  exact sep_mem_of_definable (by unfold code Puts; zfdef) (prod_mem r.triples_mem r.triples_mem)

/-- The set of triples has size at most `ℵ₁`. -/
theorem triples_hasInjectionIn : HasInjectionIn N.carrier X κ := by
  have h1 := aleph1In_mem (M := N.carrier)
  have hw := omega_subset_alephNatIn (M := N.carrier) 1
  have hsq := hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hw
  have hn : HasInjectionIn N.carrier (nodes N S E s₀) κ :=
    hasInjectionIn_trans r.nodes_mem (prod_mem h1 hS) h1
      (hasInjectionIn_of_subset r.nodes_mem ZFSet.sep_subset)
      (hasInjectionIn_trans (prod_mem h1 hS) (prod_mem h1 h1) h1
        (hasInjectionIn_prod_map h1 hS h1 h1 (hasInjectionIn_of_subset h1 fun _ h ↦ h)
          (souslinTree_empty_and_inj hS hT).2) hsq)
  exact hasInjectionIn_trans r.triples_mem (prod_mem h1 h1) h1
    (hasInjectionIn_prod_map r.nodes_mem omega_mem h1 h1 hn
      (hasInjectionIn_of_subset omega_mem hw)) hsq

/-- Only countably many triples have a given node. -/
private theorem countable_node {t : ZFSet.{u}} (ht : t ∈ S) : IsCountableIn N.carrier
    (ZFSet.sep (fun x ↦ ∃ a ∈ κ, ∃ m ∈ ZFSet.omega, x = code a t m) X) := by
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hX := r.nodes_mem
  have htN := trans hS ht
  let C := ZFSet.sep (fun a ↦ ZFSet.pair a t ∈ nodes N S E s₀) κ
  have hC : C ∈ N.carrier := sep_mem_of_definable (by zfdef) hκ
  refine countable_of_relation (sep_mem_of_definable (by unfold code; zfdef) r.triples_mem)
    (prod_mem hC hw) (isCountableIn_prod hC hw (r.countable_ordinals ht) isCountableIn_omega)
    (R := fun x y ↦ ∃ a ∈ κ, ∃ m ∈ ZFSet.omega, x = code a t m ∧ y = ZFSet.pair a m)
    (by unfold code; zfdef) (fun x hx ↦ ?_) ?_
  · obtain ⟨hx, a, ha, m, hm, rfl⟩ := ZFSet.mem_sep.mp hx
    exact ⟨_, ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_sep.mpr ⟨ha, (code_mem_triples.mp hx).1⟩, hm⟩, a, ha, m, hm, rfl, rfl⟩
  · rintro _ - _ - _ - ⟨a, -, m, -, rfl, rfl⟩ ⟨a', -, m', -, rfl, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl

/-- Only countably many triples have a given ordinal. -/
private theorem countable_ordinal {a : ZFSet.{u}} (ha : a ∈ κ) : IsCountableIn N.carrier
    (ZFSet.sep (fun x ↦ ∃ s ∈ S, ∃ m ∈ ZFSet.omega, x = code a s m) X) := by
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hX := r.nodes_mem
  have haN := trans hκ ha
  let C := ZFSet.sep (fun s ↦ ZFSet.pair a s ∈ nodes N S E s₀) S
  have hC : C ∈ N.carrier := sep_mem_of_definable (by zfdef) hS
  refine countable_of_relation (sep_mem_of_definable (by unfold code; zfdef) r.triples_mem)
    (prod_mem hC hw) (isCountableIn_prod hC hw (r.countable_nodes ha) isCountableIn_omega)
    (R := fun x y ↦ ∃ s ∈ S, ∃ m ∈ ZFSet.omega, x = code a s m ∧ y = ZFSet.pair s m)
    (by unfold code; zfdef) (fun x hx ↦ ?_) ?_
  · obtain ⟨hx, s, hs, m, hm, rfl⟩ := ZFSet.mem_sep.mp hx
    exact ⟨_, ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_sep.mpr ⟨hs, (code_mem_triples.mp hx).1⟩, hm⟩, s, hs, m, hm, rfl, rfl⟩
  · rintro _ - _ - _ - ⟨a, -, m, -, rfl, rfl⟩ ⟨a', -, m', -, rfl, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl

/-- **Sparse conflicts.** In the extension by a branch, two uncountable sets of triples have
uncountable subsets such that each member of the first is in conflict with countably many members of
the second. -/
theorem exists_sparse (hc : Coherent S) (hb : IsGeneric (souslinTreePoset S hS hT) b)
    {Y₁ Y₂ : ZFSet.{u}} (hY₁ : Y₁ ∈ (N.extend _ hb).carrier) (hY₂ : Y₂ ∈ (N.extend _ hb).carrier)
    (h₁ : Y₁ ⊆ X) (h₂ : Y₂ ⊆ X) (hu₁ : ¬ IsCountableIn (N.extend _ hb).carrier Y₁)
    (hu₂ : ¬ IsCountableIn (N.extend _ hb).carrier Y₂) :
    ∃ Y₁' ∈ (N.extend _ hb).carrier, Y₁' ⊆ Y₁ ∧ ¬ IsCountableIn (N.extend _ hb).carrier Y₁' ∧
      ∃ Y₂' ∈ (N.extend _ hb).carrier, Y₂' ⊆ Y₂ ∧ ¬ IsCountableIn (N.extend _ hb).carrier Y₂' ∧
        ∀ x ∈ Y₁', IsCountableIn (N.extend _ hb).carrier
          (ZFSet.sep (fun y ↦ ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D) Y₂') := by
  let K := (N.extend _ hb).carrier
  have hNK : N.carrier ⊆ K := subset_genericExtension _ hb.one_mem
  have h1 : aleph1In K = κ := ccc_aleph1In_eq N _ (souslinTreePoset_hasCCC S hS hT) hb
  have hκ : κ ∈ K := hNK aleph1In_mem
  have hSK : S ∈ K := hNK hS
  have hw : ZFSet.omega.{u} ∈ K := omega_mem
  have hEK : E ∈ K := hNK r.mem
  have hDK : D ∈ K := hNK r.conflicts_mem
  have hXK : X ∈ K := hNK r.triples_mem
  have lift {A} (h : IsCountableIn N.carrier A) : IsCountableIn K A :=
    let ⟨f, hf, hi⟩ := h
    ⟨f, hNK hf, hi⟩
  -- a set of triples with countably many nodes is countable, and similarly for ordinals
  have node_fibre {Y P} (hY : Y ∈ K) (hYX : Y ⊆ X) (hP : P ∈ K) (hPc : IsCountableIn K P)
      (h : ∀ x ∈ Y, ∀ a s m, x = code a s m → s ∈ P) : IsCountableIn K Y := by
    refine countable_of_fibres hY hP hPc (F := fun x s ↦ s ∈ S ∧ ∃ a ∈ κ, ∃ m ∈ ZFSet.omega,
      x = code a s m) (by unfold code; zfdef) (fun x hx ↦ ?_) fun s hs ↦ ?_
    · obtain ⟨a, ha, s, hs, m, hm, he⟩ := exists_code (hYX hx)
      exact ⟨s, h x hx a s m he, hs, a, ha, m, hm, he⟩
    · have hsK := trans hP hs
      by_cases hsS : s ∈ S
      · exact isCountableIn_of_subset (sep_mem_of_definable (by unfold code; zfdef) hY)
          (sep_mem_of_definable (by unfold code; zfdef) hXK) (fun x hx ↦
            let ⟨hx, _, h⟩ := ZFSet.mem_sep.mp hx
            ZFSet.mem_sep.mpr ⟨hYX hx, h⟩) (lift (r.countable_node hsS))
      · have he : ZFSet.sep (fun x ↦ s ∈ S ∧ ∃ a ∈ κ, ∃ m ∈ ZFSet.omega, x = code a s m) Y = ∅ :=
          (ZFSet.eq_empty _).mpr fun x hx ↦ hsS (ZFSet.mem_sep.mp hx).2.1
        exact he ▸ isCountableIn_empty
  have ordinal_fibre {Y P} (hY : Y ∈ K) (hYX : Y ⊆ X) (hP : P ∈ K) (hPc : IsCountableIn K P)
      (hPκ : P ⊆ κ) (h : ∀ x ∈ Y, ∀ a s m, x = code a s m → a ∈ P) : IsCountableIn K Y := by
    refine countable_of_fibres hY hP hPc (F := fun x a ↦ ∃ s ∈ S, ∃ m ∈ ZFSet.omega,
      x = code a s m) (by unfold code; zfdef) (fun x hx ↦ ?_) fun a ha ↦ ?_
    · obtain ⟨a, ha, s, hs, m, hm, he⟩ := exists_code (hYX hx)
      exact ⟨a, h x hx a s m he, s, hs, m, hm, he⟩
    · have haK := trans hP ha
      exact isCountableIn_of_subset (sep_mem_of_definable (by unfold code; zfdef) hY)
        (sep_mem_of_definable (by unfold code; zfdef) hXK) (fun x hx ↦
          let ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
          ZFSet.mem_sep.mpr ⟨hYX hx, h⟩) (lift (r.countable_ordinal (hPκ ha)))
  -- pass to a set of triples in `Y₂` whose nodes converge to a branch
  let T := ZFSet.sep (fun t ↦ ∃ a ∈ κ, ∃ m ∈ ZFSet.omega, code a t m ∈ Y₂) S
  have hTK : T ∈ K := sep_mem_of_definable (by unfold code; zfdef) hSK
  have hTu : ¬ IsCountableIn K T := fun h ↦ hu₂ (node_fibre hY₂ h₂ hTK h fun x hx a s m he ↦ by
    obtain ⟨hn, hm⟩ := code_mem_triples.mp (he ▸ h₂ hx)
    obtain ⟨ha, hs, -⟩ := mem_nodes.mp hn
    exact ZFSet.mem_sep.mpr ⟨hs, a, ha, m, hm, he ▸ hx⟩)
  obtain ⟨T₁, hT₁, hT₁T, hT₁u, b', hb', hbb, hconv⟩ := exists_thread hc hb hTK ZFSet.sep_subset hTu
  have hbr' := isBranch_of_isGeneric hS hT hb'
  let Z₁ := ZFSet.sep (fun y ↦ ∃ t ∈ T₁, ∃ a ∈ κ, ∃ m ∈ ZFSet.omega, y = code a t m) Y₂
  have hZ₁ : Z₁ ∈ K := sep_mem_of_definable (by unfold code; zfdef) hY₂
  have hZ₁u : ¬ IsCountableIn K Z₁ := fun h ↦ hT₁u (by
    refine countable_of_relation hT₁ hZ₁ h (R := fun t y ↦ ∃ a ∈ κ, ∃ m ∈ ZFSet.omega,
      y = code a t m) (by unfold code; zfdef) (fun t ht ↦ ?_) ?_
    · obtain ⟨-, a, ha, m, hm, h⟩ := ZFSet.mem_sep.mp (hT₁T ht)
      exact ⟨_, ZFSet.mem_sep.mpr ⟨h, t, ht, a, ha, m, hm, rfl⟩, a, ha, m, hm, rfl⟩
    · rintro t - t' - _ - ⟨a, -, m, -, rfl⟩ ⟨a', -, m', -, he⟩
      exact (code_inj he).2.1)
  let A₀ := ZFSet.sep (fun a ↦ ∃ s ∈ S, ∃ m ∈ ZFSet.omega, code a s m ∈ Y₁) κ
  have hA₀ : A₀ ∈ K := sep_mem_of_definable (by unfold code; zfdef) hκ
  have hA₀u : ¬ IsCountableIn K A₀ := fun h ↦ hu₁ (ordinal_fibre hY₁ h₁ hA₀ h ZFSet.sep_subset
    fun x hx a s m he ↦ by
      obtain ⟨hn, hm⟩ := code_mem_triples.mp (he ▸ h₁ hx)
      obtain ⟨ha, hs, -⟩ := mem_nodes.mp hn
      exact ZFSet.mem_sep.mpr ⟨ha, s, hs, m, hm, he ▸ hx⟩)
  let W (a y : ZFSet.{u}) : Prop := ∃ c ∈ κ, ∃ t ∈ S, ∃ m ∈ ZFSet.omega, y = code c t m ∧
    Puts E t c m a
  have hW : Definable2 K W := by
    unfold W code Puts
    zfdef
  rcases exists_sparse_or_common hA₀ hA₀u hZ₁ hZ₁u hW with
    ⟨A', hA', hA'₀, hA'u, Z', hZ', hZ'₁, hZ'u, hsp⟩ | ⟨A', hA', hA'₀, hA'u, hcom⟩
  · -- the case of countably many conflicts
    have hZ'₂ : Z' ⊆ Y₂ := fun z hz ↦ (ZFSet.mem_sep.mp (hZ'₁ hz)).1
    let Y₁' := ZFSet.sep (fun x ↦ ∃ a ∈ A', ∃ s ∈ S, ∃ m ∈ ZFSet.omega, x = code a s m) Y₁
    have hY₁' : Y₁' ∈ K := sep_mem_of_definable (by unfold code; zfdef) hY₁
    refine ⟨Y₁', hY₁', ZFSet.sep_subset, fun h ↦ hA'u ?_, Z', hZ', hZ'₂, hZ'u, fun x hx ↦ ?_⟩
    · refine countable_of_relation hA' hY₁' h (R := fun a x ↦ ∃ s ∈ S, ∃ m ∈ ZFSet.omega,
        x = code a s m) (by unfold code; zfdef) (fun a ha ↦ ?_) ?_
      · obtain ⟨-, s, hs, m, hm, h⟩ := ZFSet.mem_sep.mp (hA'₀ ha)
        exact ⟨_, ZFSet.mem_sep.mpr ⟨h, a, ha, s, hs, m, hm, rfl⟩, s, hs, m, hm, rfl⟩
      · rintro a - a' - _ - ⟨s, -, m, -, rfl⟩ ⟨s', -, m', -, he⟩
        exact (code_inj he).1
    obtain ⟨hx, a, haA, s, hs, m, hm, rfl⟩ := ZFSet.mem_sep.mp hx
    have hxX := h₁ hx
    obtain ⟨ha, -, hd, -⟩ := mem_nodes.mp (code_mem_triples.mp hxX).1
    have hxK := trans hXK hxX
    have haK := trans hκ ha
    have hsK := trans hSK hs
    have hmK : m ∈ K := trans hw hm
    let C := ZFSet.sep (fun c ↦ Puts E s a m c) κ
    have hC : C ∈ K := sep_mem_of_definable (by unfold Puts; zfdef) hκ
    have hCc : IsCountableIn K C := lift (r.countable_puts hs hd.1 ha hm)
    let V₁ := ZFSet.sep (fun y ↦ ∃ c ∈ C, ∃ t ∈ S, ∃ n ∈ ZFSet.omega, y = code c t n) Z'
    have hV₁ : V₁ ∈ K := sep_mem_of_definable (by unfold code; zfdef) hZ'
    have hV₁c : IsCountableIn K V₁ := ordinal_fibre hV₁
      (fun y hy ↦ h₂ (hZ'₂ (ZFSet.mem_sep.mp hy).1)) hC hCc ZFSet.sep_subset fun y hy c t n he ↦ by
        obtain ⟨-, c', hc', t', -, n', -, he'⟩ := ZFSet.mem_sep.mp hy
        exact (code_inj (he.symm.trans he')).1 ▸ hc'
    have hV₂ : ZFSet.sep (fun z ↦ W a z) Z' ∈ K := sep_mem_of_definable (by zfdef [hW]) hZ'
    refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hZ') (union_mem hV₁ hV₂)
      (fun y hy ↦ ?_) (isCountableIn_union hV₁ hV₂ hV₁c (hsp a haA))
    obtain ⟨hy, h⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨c, hc, t, ht, n, hn, rfl⟩ := exists_code (h₂ (hZ'₂ hy))
    rcases h with h | h
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨hy, c, ZFSet.mem_sep.mpr
        ⟨hc, (pair_mem_conflicts.mp h).2.2.2⟩, t, ht, n, hn, rfl⟩))
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hy, c, hc, t, ht, n, hn, rfl,
        (pair_mem_conflicts.mp h).2.2.2⟩))
  -- the case of a centred set
  exfalso
  have hT₁s {t} (ht : t ∈ T₁) : t ∈ S ∧ s₀ ⊆ t := by
    obtain ⟨hs, a, -, m, -, h⟩ := ZFSet.mem_sep.mp (hT₁T ht)
    exact ⟨hs, (mem_nodes.mp (code_mem_triples.mp (h₂ h)).1).2.2.1.1⟩
  have hs₀ : s₀ ∈ b' := by
    obtain ⟨u, hu, hd⟩ := hbr'.cofinal _ (hT.isOrdinal_dom r.node)
    obtain ⟨P, hP, hPc, h⟩ := hconv u hu
    obtain ⟨t, ht, htP⟩ := exists_mem_notMem hT₁ hT₁u hP hPc
    have hut : u ⊆ t := by_contra fun hn ↦ htP (h t ht hn)
    exact hbr'.down u hu _ r.node (subset_of_dom_subset
      (TreePoset.tree_isFunction hT (hT₁s ht).1) (hT₁s ht).2 hut hd)
  refine hA'u (show IsCountableIn (N.extend _ hb).carrier A' from ?_)
  rw [← hbb]
  refine (r.hyp b' hb' hs₀).1 A' (by rw [hbb]; exact hA')
    (fun a ha ↦ (ZFSet.mem_sep.mp (hA'₀ ha)).1) fun H hH hHA hHs ↦ ?_
  have hHf := (smallIn_iff hH).mp hHs
  have hHN : H ∈ N.carrier := by
    obtain ⟨H', hH', -, he⟩ := exists_isFiniteIn_of_finite (M := N.carrier) hHf fun a ha ↦
      trans aleph1In_mem (ZFSet.mem_sep.mp (hA'₀ (hHA ha))).1
    exact (show H' = H from ZFSet.ext he) ▸ hH'
  have hEN := r.mem
  have hκN : κ ∈ N.carrier := aleph1In_mem
  have hHκ {c} (hc : c ∈ H) : c ∈ κ := (ZFSet.mem_sep.mp (hA'₀ (hHA hc))).1
  rcases meets_or_avoids hb' hs₀ (Q := fun t ↦ ∃ a ∈ κ, ∃ m ∈ ZFSet.omega, ∀ c ∈ H,
    Puts E t a m c) (by unfold Puts; zfdef) with ⟨t, ht, a, ha, m, hm, h⟩ | ⟨u, hu, -, h⟩
  · exact ⟨a, ha, m, hm, fun c hc ↦ (r.rel_iff hb' ha hm (hHκ hc)).mpr ⟨t, ht, h c hc⟩⟩
  obtain ⟨P, hP, hPc, hPu⟩ := hconv u hu
  let P' := ZFSet.sep (fun y ↦ ∃ t ∈ P, ∃ a ∈ κ, ∃ m ∈ ZFSet.omega, y = code a t m) Z₁
  have hP' : P' ∈ K := sep_mem_of_definable (by unfold code; zfdef) hZ₁
  obtain ⟨y, hy, hyP, hyH⟩ := hcom H (hNK hHN) hHA hHf P' hP' (node_fibre hP'
    (fun y hy ↦ h₂ (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hy).1).1) hP hPc fun y hy a t m he ↦ by
      obtain ⟨-, t', ht', a', -, m', -, he'⟩ := ZFSet.mem_sep.mp hy
      exact (code_inj (he.symm.trans he')).2.1 ▸ ht')
  obtain ⟨-, t, ht, a, ha, m, hm, rfl⟩ := ZFSet.mem_sep.mp hy
  refine (h t (hT₁s ht).1 (by_contra fun hn ↦ hyP (ZFSet.mem_sep.mpr
    ⟨hy, t, hPu t ht hn, a, ha, m, hm, rfl⟩)) ⟨a, ha, m, hm, fun c hc ↦ ?_⟩).elim
  obtain ⟨a', -, t', -, m', -, he, h⟩ := hyH c hc
  obtain ⟨rfl, rfl, rfl⟩ := code_inj he
  exact h

end ColourReading

end TopologyByExample.Forcing.CoherentNormality

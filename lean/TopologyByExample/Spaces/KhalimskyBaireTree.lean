/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Refinements

/-!
# The Khalimsky Baire tree

The *Khalimsky Baire tree* `T_B` is built from a locally finite (degree at most 3) tree `G` coding
`ω^{<ω}` together with the Baire space `ω^ω` of infinite branches. Its points are the vertices and
edges of `G` and the branches `x : ℕ → ℕ`. Vertices are open points; each edge has minimal open
neighbourhood consisting of the edge and its two endpoints; each branch `x` has basic open
neighbourhoods consisting of the cone of `G` above `x|n` together with the cylinder `[x|n]`.

## Main results

* `KhalimskyBaireTree.instT0Space`: T₀.
* `KhalimskyBaireTree.not_t1Space`: not T₁.
* `KhalimskyBaireTree.instStronglyConnectedSpace`: strongly connected.
* `KhalimskyBaireTree.instStronglyParacompactSpace`: strongly paracompact.
* `KhalimskyBaireTree.not_menger`: not Menger.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

namespace KhalimskyBaireTree

/-- Vertices of the degree-3 tree coding `ω^{<ω}`: tree nodes `t` and comb vertices `c_{t,k}`. -/
inductive Vertex : Type
  | node (t : List ℕ)
  | comb (t : List ℕ) (k : ℕ)
  deriving DecidableEq

/-- Edges of the degree-3 tree: `stem t` joins `node t` to `comb t 0`; `step t k` joins `comb t k`
to `comb t (k + 1)`; `child t k` joins `comb t k` to `node (t ++ [k])`. -/
inductive Edge : Type
  | stem (t : List ℕ)
  | step (t : List ℕ) (k : ℕ)
  | child (t : List ℕ) (k : ℕ)
  deriving DecidableEq

/-- The `ω^{<ω}`-node to which a vertex belongs. -/
def Vertex.base : Vertex → List ℕ
  | .node t => t
  | .comb t _ => t

/-- The `ω^{<ω}`-node to which an edge belongs. -/
def Edge.base : Edge → List ℕ
  | .stem t => t
  | .step t _ => t
  | .child t _ => t

/-- The first (parent-side) endpoint of an edge. -/
def Edge.fst : Edge → Vertex
  | .stem t => .node t
  | .step t k => .comb t k
  | .child t k => .comb t k

/-- The second (child-side) endpoint of an edge. -/
def Edge.snd : Edge → Vertex
  | .stem t => .comb t 0
  | .step t k => .comb t (k + 1)
  | .child t k => .node (t ++ [k])

lemma Edge.fst_base (e : Edge) : e.fst.base = e.base := by
  cases e <;> rfl

lemma Edge.base_isPrefix_snd_base (e : Edge) : e.base <+: e.snd.base := by
  cases e with
  | stem t => exact List.prefix_refl t
  | step t k => exact List.prefix_refl t
  | child t k => exact List.prefix_append t [k]

/-- The finite set of edges incident to a vertex (at most three). -/
def Vertex.incidentEdges : Vertex → Finset Edge
  | .node t =>
    if h : t = [] then {.stem []} else {.stem t, .child t.dropLast (t.getLast h)}
  | .comb t 0 => {.stem t, .step t 0, .child t 0}
  | .comb t (k + 1) => {.step t k, .step t (k + 1), .child t (k + 1)}

lemma mem_incidentEdges_of_fst (e : Edge) : e ∈ e.fst.incidentEdges := by
  cases e with
  | stem t =>
    simp only [Edge.fst, Vertex.incidentEdges]
    split_ifs with h
    · subst h; simp
    · simp
  | step t k =>
    cases k <;> simp [Edge.fst, Vertex.incidentEdges]
  | child t k =>
    cases k <;> simp [Edge.fst, Vertex.incidentEdges]

lemma mem_incidentEdges_of_snd (e : Edge) : e ∈ e.snd.incidentEdges := by
  cases e with
  | stem t => simp [Edge.snd, Vertex.incidentEdges]
  | step t k => simp [Edge.snd, Vertex.incidentEdges]
  | child t k =>
    have hne : t ++ [k] ≠ [] := by simp
    simp only [Edge.snd, Vertex.incidentEdges, dite_eq_right hne, Finset.mem_insert,
      Finset.mem_singleton]
    right
    rw [List.dropLast_concat, List.getLast_concat]

/-- The initial segment of length `n` of a branch `x : ℕ → ℕ`. -/
def prefixOf (x : ℕ → ℕ) (n : ℕ) : List ℕ :=
  List.ofFn (fun i : Fin n ↦ x i)

lemma length_prefixOf (x : ℕ → ℕ) (n : ℕ) : (prefixOf x n).length = n := by
  simp [prefixOf]

lemma getElem?_prefixOf (x : ℕ → ℕ) (n k : ℕ) (hk : k < n) :
    (prefixOf x n)[k]? = some (x k) := by
  simp [prefixOf, hk]

lemma prefixOf_isPrefix_of_le (x : ℕ → ℕ) {m n : ℕ} (h : m ≤ n) :
    prefixOf x m <+: prefixOf x n := by
  rw [List.prefix_iff_eq_take]
  apply List.ext_getElem
  · simp [prefixOf, h]
  · intro i h1 h2
    simp [prefixOf]

lemma prefixOf_eq_of_isPrefix {x : ℕ → ℕ} {s t : List ℕ}
    (hst : s <+: t) (ht : prefixOf x t.length = t) : prefixOf x s.length = s := by
  have htake : t.take s.length = s := (List.prefix_iff_eq_take.1 hst).symm
  rw [← htake, ← ht]
  apply List.ext_getElem
  · simp [prefixOf, hst.length_le]
  · intro i h1 h2
    simp [prefixOf]

end KhalimskyBaireTree

/-- The Khalimsky Baire tree `T_B`: vertices and edges of the degree-3 tree coding `ω^{<ω}`,
together with the branches `ℕ → ℕ`. -/
inductive KhalimskyBaireTree : Type
  | vert (v : KhalimskyBaireTree.Vertex)
  | edge (e : KhalimskyBaireTree.Edge)
  | branch (x : ℕ → ℕ)

namespace KhalimskyBaireTree

/-- Membership in the basic open set `N_s = cone(s) ∪ [s]`. -/
def inCone (s : List ℕ) : KhalimskyBaireTree → Prop
  | .vert v => s <+: v.base
  | .edge e => s <+: e.base
  | .branch x => prefixOf x s.length = s

/-- The basic open neighbourhood `N_s = cone(s) ∪ [s]` determined by `s : List ℕ`. -/
def branchNbhd (s : List ℕ) : Set KhalimskyBaireTree :=
  {p | inCone s p}

lemma branchNbhd_anti {s t : List ℕ} (h : s <+: t) : branchNbhd t ⊆ branchNbhd s := by
  intro p hp
  cases p with
  | vert v => exact h.trans hp
  | edge e => exact h.trans hp
  | branch x => exact prefixOf_eq_of_isPrefix h hp

lemma branch_mem_branchNbhd_prefixOf (x : ℕ → ℕ) (n : ℕ) :
    branch x ∈ branchNbhd (prefixOf x n) := by
  change prefixOf x (prefixOf x n).length = prefixOf x n
  rw [length_prefixOf]

lemma prefix_comparable_of_branchNbhd_inter {s t : List ℕ}
    (h : (branchNbhd s ∩ branchNbhd t).Nonempty) : s <+: t ∨ t <+: s := by
  obtain ⟨p, hps, hpt⟩ := h
  cases p with
  | vert v => exact List.prefix_or_prefix_of_prefix hps hpt
  | edge e => exact List.prefix_or_prefix_of_prefix hps hpt
  | branch x =>
    rcases le_total s.length t.length with hle | hle
    · left
      rw [← hps, ← hpt]
      exact prefixOf_isPrefix_of_le x hle
    · right
      rw [← hps, ← hpt]
      exact prefixOf_isPrefix_of_le x hle

/-- The topology on `T_B`: open sets are upward-closed from edges to their endpoints and contain
some `branchNbhd (prefixOf x n)` around every branch `x` they contain. -/
instance instTopologicalSpace : TopologicalSpace KhalimskyBaireTree where
  IsOpen U :=
    (∀ e : Edge, edge e ∈ U → vert e.fst ∈ U ∧ vert e.snd ∈ U) ∧
    (∀ x : ℕ → ℕ, branch x ∈ U → ∃ n : ℕ, branchNbhd (prefixOf x n) ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ ⟨trivial, trivial⟩, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter s t hs ht :=
    ⟨fun e he ↦ ⟨⟨(hs.1 e he.1).1, (ht.1 e he.2).1⟩, ⟨(hs.1 e he.1).2, (ht.1 e he.2).2⟩⟩,
     fun x hx ↦ by
      obtain ⟨n₁, hn₁⟩ := hs.2 x hx.1
      obtain ⟨n₂, hn₂⟩ := ht.2 x hx.2
      refine ⟨max n₁ n₂, fun p hp ↦ ⟨hn₁ (branchNbhd_anti ?_ hp), hn₂ (branchNbhd_anti ?_ hp)⟩⟩
      · exact prefixOf_isPrefix_of_le x (le_max_left n₁ n₂)
      · exact prefixOf_isPrefix_of_le x (le_max_right n₁ n₂)⟩
  isOpen_sUnion S hS :=
    ⟨fun e ⟨u, huS, heu⟩ ↦
      ⟨⟨u, huS, ((hS u huS).1 e heu).1⟩, ⟨u, huS, ((hS u huS).1 e heu).2⟩⟩,
     fun x ⟨u, huS, hxu⟩ ↦ by
      obtain ⟨n, hn⟩ := (hS u huS).2 x hxu
      exact ⟨n, hn.trans (subset_sUnion_of_mem huS)⟩⟩

/-- `T_B` is nonempty. -/
instance instNonempty : Nonempty KhalimskyBaireTree := ⟨vert (.node [])⟩

/-- `T_B` has at least two points. -/
instance instNontrivial : Nontrivial KhalimskyBaireTree :=
  ⟨⟨vert (.node []), edge (.stem []), by simp⟩⟩

/-! ### Basic open sets -/

/-- Every vertex is an open singleton. -/
lemma isOpen_singleton_vert (v : Vertex) : IsOpen ({vert v} : Set KhalimskyBaireTree) :=
  ⟨fun _ h ↦ by simp at h, fun _ h ↦ by simp at h⟩

/-- The minimal open neighbourhood `{edge e, vert e.fst, vert e.snd}` of an edge `e`. -/
def edgeNbhd (e : Edge) : Set KhalimskyBaireTree :=
  {edge e, vert e.fst, vert e.snd}

lemma edge_mem_edgeNbhd (e : Edge) : edge e ∈ edgeNbhd e := Or.inl rfl

lemma fst_mem_edgeNbhd (e : Edge) : vert e.fst ∈ edgeNbhd e := Or.inr (Or.inl rfl)

lemma snd_mem_edgeNbhd (e : Edge) : vert e.snd ∈ edgeNbhd e := Or.inr (Or.inr rfl)

lemma isOpen_edgeNbhd (e : Edge) : IsOpen (edgeNbhd e) := by
  refine ⟨fun e' he' ↦ ?_, fun x hx ↦ ?_⟩
  · simp only [edgeNbhd, mem_insert_iff, mem_singleton_iff, reduceCtorEq, or_false] at he'
    obtain ⟨rfl⟩ := edge.inj he'
    exact ⟨fst_mem_edgeNbhd e, snd_mem_edgeNbhd e⟩
  · simp [edgeNbhd] at hx

lemma edgeNbhd_subset_of_isOpen {U : Set KhalimskyBaireTree} (hU : IsOpen U) {e : Edge}
    (he : edge e ∈ U) : edgeNbhd e ⊆ U := by
  intro p hp
  have hnb := hU.1 e he
  rcases hp with rfl | rfl | rfl
  · exact he
  · exact hnb.1
  · exact hnb.2

/-- Every `branchNbhd s` is open. -/
lemma isOpen_branchNbhd (s : List ℕ) : IsOpen (branchNbhd s) := by
  refine ⟨fun e he ↦ ?_, fun x hx ↦ ?_⟩
  · change s <+: e.base at he
    exact ⟨show s <+: e.fst.base from e.fst_base.symm ▸ he, he.trans e.base_isPrefix_snd_base⟩
  · change prefixOf x s.length = s at hx
    exact ⟨s.length, by rw [hx]⟩

/-! ### Separation axioms -/

/-- `T_B` is T₀. -/
instance instT0Space : T0Space KhalimskyBaireTree := by
  rw [t0Space_iff_inseparable]
  intro p q hpq
  cases p with
  | vert v =>
    have hq := (hpq.mem_open_iff (isOpen_singleton_vert v)).1 rfl
    exact hq.symm
  | edge e =>
    cases q with
    | vert v =>
      have hp := (hpq.mem_open_iff (isOpen_singleton_vert v)).2 rfl
      exact hp
    | edge e' =>
      have hq := (hpq.mem_open_iff (isOpen_edgeNbhd e)).1 (edge_mem_edgeNbhd e)
      simp only [edgeNbhd, mem_insert_iff, mem_singleton_iff, reduceCtorEq, or_false] at hq
      exact hq.symm
    | branch x =>
      have hq := (hpq.mem_open_iff (isOpen_edgeNbhd e)).1 (edge_mem_edgeNbhd e)
      simp [edgeNbhd] at hq
  | branch x =>
    cases q with
    | vert v =>
      have hp := (hpq.mem_open_iff (isOpen_singleton_vert v)).2 rfl
      exact hp
    | edge e =>
      have hp := (hpq.mem_open_iff (isOpen_edgeNbhd e)).2 (edge_mem_edgeNbhd e)
      simp [edgeNbhd] at hp
    | branch y =>
      congr 1
      funext k
      have hy : branch y ∈ branchNbhd (prefixOf x (k + 1)) :=
        (hpq.mem_open_iff (isOpen_branchNbhd _)).1 (branch_mem_branchNbhd_prefixOf x (k + 1))
      change prefixOf y (prefixOf x (k + 1)).length = prefixOf x (k + 1) at hy
      rw [length_prefixOf] at hy
      have hget := congrArg (fun l : List ℕ ↦ l[k]?) hy
      rw [getElem?_prefixOf y (k + 1) k (Nat.lt_succ_self k),
          getElem?_prefixOf x (k + 1) k (Nat.lt_succ_self k)] at hget
      exact (Option.some.inj hget).symm

/-- `T_B` is not T₁: `edge (stem [])` lies in the closure of `{vert (node [])}`. -/
theorem not_t1Space : ¬ T1Space KhalimskyBaireTree := by
  intro hT1
  have hopen : IsOpen ({vert (.node [])}ᶜ : Set KhalimskyBaireTree) :=
    (isClosed_singleton (x := vert (.node []))).isOpen_compl
  have he : edge (.stem []) ∈ ({vert (.node [])}ᶜ : Set KhalimskyBaireTree) := by simp
  exact (hopen.1 (.stem []) he).1 rfl

/-! ### Strongly connected -/

/-- `T_B` is strongly connected: every continuous real-valued function is constant. -/
instance instStronglyConnectedSpace : StronglyConnectedSpace KhalimskyBaireTree where
  apply_eq_apply f p q := by
    have hspec : ∀ a b : KhalimskyBaireTree,
        (∀ U, IsOpen U → a ∈ U → b ∈ U) → f a = f b := by
      intro a b hab
      by_contra hne
      have hopen : IsOpen (f ⁻¹' ({f b}ᶜ : Set ℝ)) :=
        isClosed_singleton.isOpen_compl.preimage f.continuous
      exact hab _ hopen hne rfl
    have hedge_fst : ∀ e : Edge, f (edge e) = f (vert e.fst) := fun e ↦
      hspec _ _ fun U hU heU ↦ (hU.1 e heU).1
    have hedge_snd : ∀ e : Edge, f (edge e) = f (vert e.snd) := fun e ↦
      hspec _ _ fun U hU heU ↦ (hU.1 e heU).2
    have hcomb : ∀ t k, f (vert (.comb t k)) = f (vert (.node t)) := by
      intro t k
      induction k with
      | zero => exact (hedge_snd (.stem t)).symm.trans (hedge_fst (.stem t))
      | succ k ih =>
        rw [← ih]
        exact (hedge_snd (.step t k)).symm.trans (hedge_fst (.step t k))
    have hnode : ∀ t, f (vert (.node t)) = f (vert (.node [])) := by
      intro t
      induction t using List.reverseRecOn with
      | nil => rfl
      | append_singleton t k ih =>
        rw [← ih, ← hcomb t k]
        exact (hedge_snd (.child t k)).symm.trans (hedge_fst (.child t k))
    have hvert : ∀ v, f (vert v) = f (vert (.node [])) := by
      intro v
      cases v with
      | node t => exact hnode t
      | comb t k => rw [hcomb t k, hnode t]
    have hval : ∀ z, f z = f (vert (.node [])) := by
      intro z
      cases z with
      | vert v => exact hvert v
      | edge e => rw [hedge_fst e, hvert e.fst]
      | branch x =>
        by_contra hne
        have hopen : IsOpen (f ⁻¹' ({f (vert (.node []))}ᶜ : Set ℝ)) :=
          isClosed_singleton.isOpen_compl.preimage f.continuous
        obtain ⟨n, hn⟩ := hopen.2 x hne
        have hmem : vert (.node (prefixOf x n)) ∈ branchNbhd (prefixOf x n) :=
          List.prefix_refl _
        exact hn hmem (hnode (prefixOf x n))
    rw [hval p, hval q]

/-! ### Strongly paracompact -/

/-- `T_B` is strongly paracompact. -/
instance instStronglyParacompactSpace : StronglyParacompactSpace KhalimskyBaireTree where
  refineCover U hU_open hU_cov := by
    classical
    let S : Set (List ℕ) := {s | ∃ u ∈ U, branchNbhd s ⊆ u}
    let C : Set (List ℕ) := {s ∈ S | ∀ s', s' <+: s → s' ∈ S → s' = s}
    have hC_prefix : ∀ s ∈ S, ∃ c ∈ C, c <+: s := by
      intro s hs
      have hex : ∃ n, s.take n ∈ S := ⟨s.length, by simpa using hs⟩
      let n := Nat.find hex
      have hn : s.take n ∈ S := Nat.find_spec hex
      have hmin : ∀ m < n, s.take m ∉ S := fun m hm ↦ Nat.find_min hex hm
      refine ⟨s.take n, ⟨hn, fun s' hs' hs'S ↦ ?_⟩, List.take_prefix n s⟩
      have hlen : s'.length ≤ (s.take n).length := hs'.length_le
      have hlen_le_n : s'.length ≤ n := hlen.trans (List.length_take_le n s)
      have hs'_eq : s' = s.take s'.length := by
        have h1 := List.prefix_iff_eq_take.1 hs'
        rw [List.take_take, Nat.min_eq_left hlen_le_n] at h1
        exact h1
      by_cases hlt : s'.length < n
      · exact (hmin s'.length hlt (hs'_eq ▸ hs'S)).elim
      · have heq : s'.length = n := le_antisymm hlen_le_n (Nat.not_lt.1 hlt)
        rw [hs'_eq, heq]
    let E : Set Edge := {e | ∀ s ∈ C, ¬ (s <+: e.base)}
    let V₀ : Set (Set KhalimskyBaireTree) := (branchNbhd '' C) ∪ (edgeNbhd '' E)
    refine ⟨fun _ ↦ V₀, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
    · rintro _ (⟨s, _, rfl⟩ | ⟨e, _, rfl⟩)
      · exact isOpen_branchNbhd s
      · exact isOpen_edgeNbhd e
    · refine eq_univ_of_forall fun p ↦ mem_sUnion.2 ?_
      cases p with
      | branch x =>
        obtain ⟨u, huU, hxu⟩ := Refinements.member hU_cov (branch x)
        obtain ⟨n, hn⟩ := (hU_open u huU).2 x hxu
        have hS : prefixOf x n ∈ S := ⟨u, huU, hn⟩
        obtain ⟨c, hcC, hcp⟩ := hC_prefix _ hS
        exact ⟨branchNbhd c, Or.inl ⟨c, hcC, rfl⟩,
          branchNbhd_anti hcp (branch_mem_branchNbhd_prefixOf x n)⟩
      | edge e =>
        by_cases hcone : ∃ s ∈ C, s <+: e.base
        · obtain ⟨s, hsC, hs⟩ := hcone
          exact ⟨branchNbhd s, Or.inl ⟨s, hsC, rfl⟩, hs⟩
        · push Not at hcone
          exact ⟨edgeNbhd e, Or.inr ⟨e, hcone, rfl⟩, edge_mem_edgeNbhd e⟩
      | vert v =>
        by_cases hcone : ∃ s ∈ C, s <+: v.base
        · obtain ⟨s, hsC, hs⟩ := hcone
          exact ⟨branchNbhd s, Or.inl ⟨s, hsC, rfl⟩, hs⟩
        · push Not at hcone
          cases v with
          | node t =>
            have heE : Edge.stem t ∈ E := hcone
            exact ⟨edgeNbhd (.stem t), Or.inr ⟨.stem t, heE, rfl⟩, fst_mem_edgeNbhd (.stem t)⟩
          | comb t k =>
            have heE : Edge.step t k ∈ E := hcone
            exact ⟨edgeNbhd (.step t k), Or.inr ⟨.step t k, heE, rfl⟩,
              fst_mem_edgeNbhd (.step t k)⟩
    · rintro _ (⟨s, hsC, rfl⟩ | ⟨e, _, rfl⟩)
      · exact hsC.1
      · obtain ⟨u, huU, heu⟩ := Refinements.member hU_cov (edge e)
        exact ⟨u, huU, edgeNbhd_subset_of_isOpen (hU_open u huU) heu⟩
    · -- Star-finiteness
      have hmeet_edge_cone : ∀ e ∈ E, ∀ s ∈ C,
          (edgeNbhd e ∩ branchNbhd s).Nonempty →
          ∃ (t : List ℕ) (k : ℕ), e = .child t k ∧ s = t ++ [k] := by
        intro e heE s hsC ⟨p, hpe, hps⟩
        rcases hpe with rfl | rfl | rfl
        · exact (heE s hsC hps).elim
        · exact (heE s hsC (e.fst_base ▸ hps)).elim
        · cases e with
          | stem t => exact (heE s hsC hps).elim
          | step t k => exact (heE s hsC hps).elim
          | child t k =>
            change s <+: t ++ [k] at hps
            have hnot : ¬ (s <+: t) := heE s hsC
            refine ⟨t, k, rfl, ?_⟩
            rcases hps with ⟨r, hr⟩
            cases r with
            | nil => simpa using hr
            | cons a l =>
              exfalso
              apply hnot
              have hlen : s.length ≤ t.length := by
                have := congrArg List.length hr
                simp only [List.length_append, List.length_cons, List.length_nil] at this
                omega
              have h1 := congrArg (List.take s.length) hr
              rw [List.take_left, List.take_append_of_le_length hlen] at h1
              exact h1 ▸ List.take_prefix s.length t
      rintro w (⟨s, hsC, rfl⟩ | ⟨e, heE, rfl⟩)
      · have h1 : {v ∈ branchNbhd '' C | (v ∩ branchNbhd s).Nonempty}.Finite := by
          refine (finite_singleton (branchNbhd s)).subset ?_
          rintro _ ⟨⟨s', hs'C, rfl⟩, hne⟩
          rcases prefix_comparable_of_branchNbhd_inter hne with hle | hle
          · rw [hsC.2 s' hle hs'C.1]; rfl
          · rw [hs'C.2 s hle hsC.1]; rfl
        have h2 : {v ∈ edgeNbhd '' E | (v ∩ branchNbhd s).Nonempty}.Finite := by
          by_cases hs0 : s = []
          · refine finite_empty.subset ?_
            rintro _ ⟨⟨e, heE, rfl⟩, hne⟩
            obtain ⟨t, k, _, hseq⟩ := hmeet_edge_cone e heE s hsC hne
            simp [hs0] at hseq
          · refine (finite_singleton (edgeNbhd (.child s.dropLast (s.getLast hs0)))).subset ?_
            rintro _ ⟨⟨e, heE, rfl⟩, hne⟩
            obtain ⟨t, k, rfl, hseq⟩ := hmeet_edge_cone e heE s hsC hne
            have hd : s.dropLast = t := by rw [hseq, List.dropLast_concat]
            have hg : s.getLast hs0 = k := by simp [hseq]
            rw [hd, hg]; rfl
        refine (h1.union h2).subset ?_
        rintro v ⟨hv1 | hv2, hne⟩
        · exact Or.inl ⟨hv1, hne⟩
        · exact Or.inr ⟨hv2, hne⟩
      · have h1 : {v ∈ branchNbhd '' C | (v ∩ edgeNbhd e).Nonempty}.Finite := by
          refine Set.Subsingleton.finite ?_
          rintro _ ⟨⟨s₁, hs₁C, rfl⟩, hne₁⟩ _ ⟨⟨s₂, hs₂C, rfl⟩, hne₂⟩
          obtain ⟨t₁, k₁, he1, hs1⟩ :=
            hmeet_edge_cone e heE s₁ hs₁C (inter_comm _ _ ▸ hne₁)
          obtain ⟨t₂, k₂, he2, hs2⟩ :=
            hmeet_edge_cone e heE s₂ hs₂C (inter_comm _ _ ▸ hne₂)
          have htk := he1.symm.trans he2
          obtain ⟨rfl, rfl⟩ := Edge.child.inj htk
          rw [hs1, hs2]
        have h2 : {v ∈ edgeNbhd '' E | (v ∩ edgeNbhd e).Nonempty}.Finite := by
          let F : Finset Edge := insert e (e.fst.incidentEdges ∪ e.snd.incidentEdges)
          refine (F.finite_toSet.image edgeNbhd).subset ?_
          rintro _ ⟨⟨e', _, rfl⟩, ⟨p, hpe', hpe⟩⟩
          refine ⟨e', ?_, rfl⟩
          change e' ∈ F
          simp only [F, Finset.mem_insert, Finset.mem_union]
          rcases hpe with rfl | rfl | rfl
          · rcases hpe' with h | h | h
            · exact Or.inl (edge.inj h).symm
            · simp at h
            · simp at h
          · rcases hpe' with h | h | h
            · simp at h
            · right; left
              have hv := vert.inj h
              exact hv ▸ mem_incidentEdges_of_fst e'
            · right; left
              have hv := vert.inj h
              exact hv ▸ mem_incidentEdges_of_snd e'
          · rcases hpe' with h | h | h
            · simp at h
            · right; right
              have hv := vert.inj h
              exact hv ▸ mem_incidentEdges_of_fst e'
            · right; right
              have hv := vert.inj h
              exact hv ▸ mem_incidentEdges_of_snd e'
        refine (h1.union h2).subset ?_
        rintro v ⟨hv1 | hv2, hne⟩
        · exact Or.inl ⟨hv1, hne⟩
        · exact Or.inr ⟨hv2, hne⟩

/-! ### Not Menger -/

/-- `T_B` is not Menger. -/
theorem not_menger : ¬ CoverGames.Wins .point .fin .sequence KhalimskyBaireTree := by
  intro hM
  let treePart : Set KhalimskyBaireTree := {p | ∀ x, p ≠ branch x}
  have htree_open : IsOpen treePart :=
    ⟨fun _ _ ↦ ⟨fun _ h ↦ by simp at h, fun _ h ↦ by simp at h⟩,
     fun x hx ↦ (hx x rfl).elim⟩
  let layer (n k : ℕ) : Set KhalimskyBaireTree :=
    ⋃ (s : List ℕ) (_ : s.length = n + 1 ∧ s[n]? = some k), branchNbhd s
  have hlayer_open : ∀ n k, IsOpen (layer n k) := fun n k ↦
    isOpen_iUnion fun s ↦ isOpen_iUnion fun _ ↦ isOpen_branchNbhd s
  have hlayer_branch : ∀ n k (x : ℕ → ℕ), branch x ∈ layer n k ↔ x n = k := by
    intro n k x
    constructor
    · intro h
      simp only [layer, mem_iUnion] at h
      obtain ⟨s, ⟨hlen, hget⟩, hx⟩ := h
      change prefixOf x s.length = s at hx
      rw [hlen] at hx
      have h1 := getElem?_prefixOf x (n + 1) n (Nat.lt_succ_self n)
      rw [hx, hget] at h1
      exact (Option.some.inj h1).symm
    · intro h
      simp only [layer, mem_iUnion]
      refine ⟨prefixOf x (n + 1), ⟨length_prefixOf x (n + 1), ?_⟩,
        branch_mem_branchNbhd_prefixOf x (n + 1)⟩
      rw [getElem?_prefixOf x (n + 1) n (Nat.lt_succ_self n), h]
  have hlayer_inj : ∀ n, Injective (layer n) := by
    intro n k₁ k₂ h
    have hmem : branch (fun _ ↦ k₁) ∈ layer n k₂ := by
      rw [← h, hlayer_branch]
    exact (hlayer_branch n k₂ _).1 hmem
  let U (n : ℕ) : Set (Set KhalimskyBaireTree) := insert treePart (range (layer n))
  have hU_legal : ∀ n, CoverGames.Legal .point (U n) := by
    intro n
    refine ⟨⟨treePart, mem_insert _ _⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro u (rfl | ⟨k, rfl⟩)
      · exact htree_open
      · exact hlayer_open n k
    · rintro _ ⟨p, rfl⟩
      cases p with
      | vert v =>
        exact ⟨treePart, mem_insert _ _, singleton_subset_iff.2 fun _ h ↦ by simp at h⟩
      | edge e =>
        exact ⟨treePart, mem_insert _ _, singleton_subset_iff.2 fun _ h ↦ by simp at h⟩
      | branch x =>
        exact ⟨layer n (x n), Or.inr ⟨x n, rfl⟩,
          singleton_subset_iff.2 ((hlayer_branch n (x n) x).2 rfl)⟩
  obtain ⟨F, _, hw⟩ := hM.out
  obtain ⟨hs, hcov⟩ := hw U hU_legal
  have hex : ∀ n, ∃ k, layer n k ∉ F U n := by
    intro n
    have hfin : {k : ℕ | layer n k ∈ F U n}.Finite :=
      (hs n).2.preimage (hlayer_inj n).injOn
    obtain ⟨k, hk⟩ := Infinite.exists_notMem_finset hfin.toFinset
    exact ⟨k, fun h ↦ hk (hfin.mem_toFinset.2 h)⟩
  choose x hx using hex
  obtain ⟨u, hu, hxsub⟩ := hcov {branch x} ⟨branch x, rfl⟩
  obtain ⟨n, hun⟩ := mem_iUnion.1 hu
  have hxmem : branch x ∈ u := hxsub (mem_singleton _)
  rcases (hs n).1 hun with rfl | ⟨k, rfl⟩
  · exact hxmem x rfl
  · have hkx : x n = k := (hlayer_branch n k x).1 hxmem
    exact hx n (hkx ▸ hun)

end KhalimskyBaireTree

end TopologyByExample

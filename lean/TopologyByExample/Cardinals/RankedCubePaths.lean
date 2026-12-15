/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.RankedCube

/-!
# Paths with prescribed finite restrictions

Give each finite prescription a fresh root. At each stage add to its positive
coordinates the path from that root determined by the stage. A countable
set of coordinates can see infinitely many nodes of a path only if its
downward closure contains that entire path. Root labels then determine the
finite modifications too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.RankedCube

variable {K A : Type}

private abbrev Coord (K : Type) := K × List K
private abbrev Task (K : Type) := Finset (Coord K) × Finset (Coord K)

private theorem mk_coord [Infinite K] : #(Coord K) = #K := by
  rw [mk_prod, lift_id, lift_id, mk_list_eq_mk, Cardinal.mul_eq_self (aleph0_le_mk K)]

private theorem mk_task [Infinite K] : #(Task K) = #K := by
  rw [mk_prod, lift_id, mk_finset_of_infinite, mk_coord, Cardinal.mul_eq_self (aleph0_le_mk K)]

/-- Choose distinct labels avoiding all the roots mentioned in each prescription. -/
private theorem roots [Infinite K] :
    ∃ r : Task K → K, Function.Injective r ∧ ∀ d, ∀ j ∈ d.1, j.1 ≠ r d := by
  classical
  have he : #(Task K × ℕ) = #K := by
    rw [mk_prod, lift_id, lift_id, mk_task, mk_nat, mul_eq_max (aleph0_le_mk K) le_rfl,
      max_eq_left (aleph0_le_mk K)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  have ex (d : Task K) : ∃ n : ℕ, ∀ j ∈ d.1, j.1 ≠ e (d, n) := by
    have hi : (range fun n ↦ e (d, n)).Infinite :=
      infinite_range_of_injective (fun _ _ h ↦ congrArg Prod.snd (e.injective h))
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (hi.sdiff (d.1.finite_toSet.image Prod.fst)).nonempty
    exact ⟨n, fun j hj h ↦ hn ⟨j, hj, h⟩⟩
  choose n hn using ex
  exact ⟨fun d ↦ e (d, n d), fun _ _ h ↦ congrArg Prod.fst (e.injective h), hn⟩

private def node (r : K) (f : ℕ → K) (n : ℕ) : Coord K := (r, (List.range n).map f)

private theorem path_inf (r : K) (f : ℕ → K) : (range (node r f)).Infinite := by
  apply infinite_range_of_injective
  intro n m h
  simpa [node] using congrArg (fun j : Coord K ↦ j.2.length) h

private def supp (r : Task K → K) (f : A → ℕ → K) (z : Task K × A) : Set (Coord K) :=
  (z.1.2 : Set (Coord K)) ∪ range (node (r z.1) (f z.2))

private theorem supp_inf (r : Task K → K) (f : A → ℕ → K) (z : Task K × A) :
    (supp r f z).Infinite := (path_inf _ _).mono subset_union_right

private theorem long_node {r : K} {f : ℕ → K} {C : Set (Coord K)}
    (h : (range (node r f) ∩ C).Infinite) (n : ℕ) :
    ∃ m ≥ n, node r f m ∈ C := by
  obtain ⟨_, ⟨⟨m, rfl⟩, hm⟩, hlt⟩ :=
    (h.sdiff ((finite_lt_nat n).image (node r f))).nonempty
  exact ⟨m, le_of_not_gt fun hmn ↦ hlt ⟨m, hmn, rfl⟩, hm⟩

private theorem supp_inj {r : Task K → K} {f : A → ℕ → K} (hr : Function.Injective r)
    (hf : Function.Injective f) : Function.Injective (supp r f) := by
  intro x y h
  have hpath : (range (node (r x.1) (f x.2)) ∩ range (node (r y.1) (f y.2))).Infinite := by
    apply ((path_inf (r x.1) (f x.2)).sdiff y.1.2.finite_toSet).mono
    intro j hj
    refine ⟨hj.1, ?_⟩
    have hy : j ∈ supp r f y := h ▸ (show j ∈ supp r f x from Or.inr hj.1)
    exact Or.resolve_left hy hj.2
  obtain ⟨_, ⟨_, h₁⟩, ⟨_, h₂⟩⟩ := hpath.nonempty
  refine Prod.ext (hr (congrArg Prod.fst (h₁.trans h₂.symm))) (hf ?_)
  funext i
  obtain ⟨m, hm, n, hn⟩ := long_node hpath (i + 1)
  have he : n = m := by simpa [node] using congrArg (fun j : Coord K ↦ j.2.length) hn
  subst n
  have eq := congrArg Prod.snd hn
  simpa [node, List.getElem?_map, List.getElem?_range (show i < m from hm)] using
    congrArg (fun l : List K ↦ l[i]?) eq.symm

private theorem reflect {r : Task K → K} (hr : Function.Injective r) (f : A → ℕ → K)
    (C : Set (Coord K)) (hc : C.Countable) :
    ∃ S : Set (Coord K), S.Countable ∧ ∀ z, (supp r f z ∩ C).Infinite → supp r f z ⊆ S := by
  let P := ⋃ j ∈ C, range (fun n : ℕ ↦ (j.1, j.2.take n))
  let D := r ⁻¹' (Prod.fst '' C)
  let Q := ⋃ d ∈ D, (d.2 : Set (Coord K))
  have hp : P.Countable := hc.biUnion fun _ _ ↦ countable_range _
  have hq : Q.Countable :=
    ((hc.image Prod.fst).preimage hr).biUnion fun d _ ↦ d.2.countable_toSet
  refine ⟨P ∪ Q, hp.union hq, fun z hz ↦ ?_⟩
  have hi : (range (node (r z.1) (f z.2)) ∩ C).Infinite := by
    refine (hz.sdiff z.1.2.finite_toSet).mono fun j hj ↦ ?_
    exact ⟨Or.resolve_left hj.1.1 hj.2, hj.1.2⟩
  rintro j (hj | ⟨n, rfl⟩)
  · obtain ⟨m, _, hm⟩ := long_node hi 0
    exact Or.inr (mem_iUnion₂.mpr ⟨z.1, ⟨_, hm, rfl⟩, hj⟩)
  · obtain ⟨m, hnm, hm⟩ := long_node hi n
    refine Or.inl (mem_iUnion₂.mpr ⟨_, hm, n, ?_⟩)
    dsimp [node]
    rw [← List.map_take, List.take_range, min_eq_left hnm]

/-- At a cardinal with more countable sequences than elements, the corresponding
successor can index the stages of a scheme. -/
theorem exists_scheme {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (h : κ < κ ^ ℵ₀) :
    Nonempty (Scheme κ) := by
  classical
  have : Infinite κ.out := aleph0_le_mk_iff.mp (by rwa [mk_out])
  have hle : #(SuccOrdIdx κ) ≤ #(ℕ → κ.out) := by
    simp only [mk_succOrdIdx, mk_arrow, lift_id, mk_out, mk_nat]
    exact Order.succ_le_of_lt h
  obtain ⟨f⟩ := hle
  obtain ⟨r, hr, havoid⟩ := roots (K := κ.out)
  let p := supp r f
  let g (z : Task κ.out × SuccOrdIdx κ) (j : Coord κ.out) := decide (j ∈ p z)
  have hg (z) : {j | g z j = true} = p z := by ext; simp [g]
  refine ⟨{
    J := Coord κ.out
    Z := Task κ.out × SuccOrdIdx κ
    stage := Prod.snd
    code := g
    inj := ?_
    infinite := fun z ↦ by rw [hg]; exact supp_inf _ _ _
    hits := ?_
    reflect := fun C hc ↦ ?_
    mk_j := mk_coord.trans (mk_out _)
    mk_z := ?_
  }⟩
  · intro x y he
    apply supp_inj hr f.injective
    change p x = p y
    rw [← hg, he, hg]
  · intro V hV ⟨x, hx⟩ α
    obtain ⟨F, t, ht, hsub⟩ := isOpen_pi_iff.mp hV x hx
    let d := (F, F.filter (fun j ↦ x j = true))
    refine ⟨(d, α), rfl, hsub fun i hi ↦ ?_⟩
    have hnot : i ∉ range (node (r d) (f α)) := by
      rintro ⟨m, he⟩
      exact havoid d i hi (congrArg Prod.fst he.symm)
    have he : g (d, α) i = x i := by
      simp only [g, p, supp, mem_union, hnot, or_false]
      have hiF : i ∈ F := hi
      simp [d, hiF]
    rw [he]
    exact (ht i hi).2
  · simpa only [hg] using reflect hr f C hc
  · rw [mk_prod, lift_id, lift_id, mk_task, mk_out, mk_succOrdIdx]
    rw [mul_eq_max hκ (hκ.trans (Order.le_succ _)), max_eq_right (Order.le_succ _)]

end TopologyByExample.Cardinals.RankedCube

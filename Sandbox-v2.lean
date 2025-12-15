import Init.Data.List
import Matroid.Graph.Basic
import Matroid.Graph.WList.Defs
import Matroid.Graph.Walk.Cycle
import Matroid.Graph.Walk.Path

open Graph List WList

variable {α β : Type*} {G : Graph α β} {u v : α} {P P₁ P₂: WList α β}

#check Graph α β

#check V(G)

#check P.vertex.tail

lemma path_nil_iff_first_eq_last (hP : G.IsPath P) : P.first = P.last → P = WList.nil P.first := by
  intro h
  have h₁ : P.vertex.Nodup := hP.nodup

  have h₃ : P.vertex = (P.first :: P.vertex.tail) := by
    sorry

  have h₂ : P.first ∉ P.vertex.tail := by
    apply List.Nodup.notMem
    sorry

  sorry

-- theorem two_paths_implies_cycle (hP₁ : G.IsPath P₁) (hP₂ : G.IsPath P₂)
-- (hfirst : P₁.first = P₂.first) (hlast : P₁.last = P₂.last) :
-- P₁ ≠ P₂ → ∃ C, G.IsCycle C := by
--   intro hdiff
--   induction P₁ with
--   | @nil u =>
--     simp only [nil_first] at hfirst
--     simp only [nil_last] at hlast
--     rw [hfirst] at hlast
--     sorry
--   | @cons u e w hw =>
--     sorry
